//
//  ViewController.swift
//  LengthConverter
//
//  Created by Eziz on 14.09.25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var inputTextField: UITextField!
    @IBOutlet weak var unitSegmentedControl: UISegmentedControl!
            
    @IBOutlet weak var resultLabel: UILabel!
    
    @IBAction func calculateButtonTapped(_ sender: UIButton) {
    }
    
    @IBAction func segmentedControlValueChanged(_ sender: UISegmentedControl) {
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
            }
            
            // MARK: - Private Methods
            private func setupUI() {
                inputTextField.delegate = self
                inputTextField.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
                
                // Скрываем клавиатуру по тапу на экран
                let tapGesture = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
                view.addGestureRecognizer(tapGesture)
            }
            
            @objc private func textFieldDidChange() {
                calculateConversion()
            }
            
            @objc private func hideKeyboard() {
                view.endEditing(true)
            }
            
            private func calculateConversion() {
                guard let inputText = inputTextField.text,
                      !inputText.isEmpty,
                      let meters = Double(inputText.replacingOccurrences(of: ",", with: ".")) else {
                    resultLabel.text = "Введите корректное число"
                    return
                }
                
                let selectedIndex = unitSegmentedControl.selectedSegmentIndex
                let result: Double
                let unitName: String
                
                switch selectedIndex {
                case 0: // Километры
                    result = meters / 1000
                    unitName = "километрах"
                case 1: // Дециметры
                    result = meters * 10
                    unitName = "дециметрах"
                case 2: // Сантиметры
                    result = meters * 100
                    unitName = "сантиметрах"
                case 3: // Миллиметры
                    result = meters * 1000
                    unitName = "миллиметрах"
                case 4: // Метры (исходная)
                    result = meters
                    unitName = "метрах"
                default:
                    result = meters
                    unitName = "метрах"
                }
                
                // Форматирование числа
                let formatter = NumberFormatter()
                formatter.numberStyle = .decimal
                formatter.maximumFractionDigits = 4
                formatter.decimalSeparator = ","
                
                if let formattedResult = formatter.string(from: NSNumber(value: result)) {
                    resultLabel.text = "\(formattedResult) \(unitName)"
                } else {
                    resultLabel.text = "Ошибка расчета"
                }
            }
        }

        // MARK: - UITextFieldDelegate
        extension ViewController: UITextFieldDelegate {
            func textFieldShouldReturn(_ textField: UITextField) -> Bool {
                hideKeyboard()
                calculateConversion()
                return true
            }
            
            func textFieldDidEndEditing(_ textField: UITextField) {
                calculateConversion()
            }
        }
