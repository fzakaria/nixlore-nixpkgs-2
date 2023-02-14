From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages3.gdtoolkit: fixup loose lark dependency
Date: Tue, 14 Feb 2023 10:53:29 +0000
Message-ID: <216280.c1429521866@nixpkgs.nixlore.dev>
In-Reply-To: <216280@nixpkgs.nixlore.dev>
References: <216280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216280#issuecomment-1429521866
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the tests to work mostly (can post the required changes later today), but I'm afraid that they turned out to reveal the problem I suspected: `gdtoolkit` really isn't compatible with our version of `lark`.

  Test results with lark 0.8.0 (before this PR):
```
=========================== short test summary info ============================
FAILED tests/test_nearley/test_nearley.py::TestNearley::test_css - FileNotFoundError: [Errno 2] No such file or directory: '/build/source/test...
FAILED tests/test_nearley/test_nearley.py::TestNearley::test_include - FileNotFoundError: [Errno 2] No such file or directory: '/build/source/test...
FAILED tests/test_nearley/test_nearley.py::TestNearley::test_multi_include - FileNotFoundError: [Errno 2] No such file or directory: '/build/source/test...
============ 3 failed, 572 passed, 60 skipped, 2 warnings in 15.89s ============
```
  Test results for this PR (lark 1.1.5):
```
=========================== short test summary info ============================
FAILED tests/formatter/test_basics.py::test_formatting[tool-tool\n] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_executable.py::test_valid_file_formatting - AssertionError: assert 1 == 0
FAILED tests/formatter/test_executable.py::test_valid_files_formatting - AssertionError: assert 1 == 0
FAILED tests/formatter/test_executable.py::test_valid_files_formatting_with_nonexistent_one_keepgoing - AssertionError: assert 0 == 3
FAILED tests/formatter/test_executable.py::test_valid_files_formatting_with_invalid_one_keepgoing - AssertionError: assert 0 == 3
FAILED tests/formatter/test_executable.py::test_valid_formatted_file_checking - AssertionError: assert 1 == 0
FAILED tests/formatter/test_executable.py::test_valid_unformatted_file_checking - assert 28 == 2
FAILED tests/formatter/test_executable.py::test_valid_unformatted_files_checking_with_invalid_one_keepgoing - assert 'Traceback' not in "Traceback (...ansformer'\n"
FAILED tests/formatter/test_executable.py::test_valid_formatted_files_checking_with_nonexistent_one_keepgoing - AssertionError: assert 0 == 1
FAILED tests/formatter/test_executable.py::test_valid_formatted_files_checking_with_invalid_one_keepgoing - AssertionError: assert 0 == 1
FAILED tests/formatter/test_executable.py::test_valid_unformatted_file_diff - assert '+++' in 'Traceback (most recent call last):\n  File "/nix/store/4zr...
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[enum-comments] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[compound-function-statements] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[or-xor-and-shift-bitwise-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[blank-line-squeezing] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[complex-export-statements] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[assignment-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[strings] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[short-dict-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[static-function-surroundings] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[subscription-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[enum-w-long-name] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[short-boolean-test-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[extra-function-definitions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[enum-name-not-long-enough] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[negation-n-bitwise-not-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[puppet-var] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[standalone-comments-in-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[empty-enum] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[force-multiline-dict] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[call-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[comment-corner-case] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[class-name-statement] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[assert] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[regular-enum-force-multiline] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[array-n-dict-expression-comments] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[regular-long-enum] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[simple-function-statements] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[blockless-func-n-func-suite] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[enum-operations] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[simple-atom-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[complex-class-name-w-extends-statement] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[nested-classes] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[short-array-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[attribute-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[setget] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[simple-class-stmts] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[blank-line-adding] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[simple-function-definitions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[type-test-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[long-boolean-test-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[blockless-class] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[simple-nested-class-stmts] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[complex-signal-statements] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[bug-127-hashtag-corner-case] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[complex-extends-statements] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[simple-classes-and-functions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[simple-class-statements] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[long-array-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[level-0-comment-preservation] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[class-stmt-chain] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[force-multiline-array] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[turn-spaces-into-tabs] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[type-cast-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[multiline-string] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[long-dict-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[if-corner-case] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[underscored-numeric-literals] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[utf-8-characters] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[comment-corner-cases] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[bug-70-ternary-corner-case] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[parentheses-expressions-preservation] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[long-arithmetic-expression] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[class-name-w-extends-statement] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[multiplication-division-remainder-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[regular-enum] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[test-corner-cases] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[complex-trailing-comma-scenarios] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[multiline-preload-workaround] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[addition-n-subtraction-expressions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[simple-match-statements] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[inline-comments-on-compound-stmts] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[if-elif-else-comments] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[parentheses-expressions-removal] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[bug-136-empty-comma-separated-list] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[leading-and-trailing-wss-w-comments] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[class-name-statement-w-string] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_input_output_pairs.py::test_input_output_pair[complex-function-definitions] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/formatter/test_real_world_scripts.py::test_real_world_script[MarkovianPCG.gd] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/linter/test_basic_checks.py::test_expression_not_assigned_nok[func foo():\n    1 + 1\n] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/linter/test_basic_checks.py::test_unnecessary_pass_nok[func foo():\n    pass\n    1 + 1\n] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/linter/test_basic_checks.py::test_unnecessary_pass_nok[func foo():\n    if x: pass; 1+1\n] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/linter/test_basic_checks.py::test_duplicated_load_nok[\nconst B = preload('b')\nvar A = load('a')\nfunc foo():\n    var X = load('a')\n] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/linter/test_basic_checks.py::test_duplicated_load_nok[\nconst B = preload('b')\nvar A = load('a')\nfunc foo():\n    var X = preload('a')\n] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/linter/test_basic_checks.py::test_comparison_with_itself_nok[func foo():\n    if 1 == 1:\n        return 1\n    return 0\n] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/linter/test_basic_checks.py::test_comparison_with_itself_nok[func foo(x):\n    if x == x:\n        return 1\n    return 0\n] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/linter/test_basic_checks.py::test_comparison_with_itself_nok[func foo():\n    if "a" == "a":\n        return 1\n    return 0\n] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/linter/test_basic_checks.py::test_comparison_with_itself_nok[func foo():\n    if (x + 1) == (x + 1):\n        return 1\n    return 0\n] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/linter/test_class_checks.py::test_class_definitions_order_nok[extends Node\ntool\n] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/linter/test_class_checks.py::test_class_definitions_order_nok[tool;extends Node\ntool\n] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/linter/test_class_checks.py::test_class_definitions_order_nok[\nclass X: extends Node;tool\n] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/linter/test_design_checks.py::test_max_public_methods_nok[\nfunc foo1():\n    pass\nfunc foo2():\n    pass\nfunc foo3():\n    pass\nfunc foo4():\n    pass\nfunc foo5():\n    pass\nfunc foo6():\n    pass\nfunc foo7():\n    pass\nfunc foo8():\n    pass\nfunc foo9():\n    pass\nfunc foo10():\n    pass\nfunc foo11():\n    pass\nfunc foo12():\n    pass\nfunc foo13():\n    pass\nfunc foo14():\n    pass\nfunc foo15():\n    pass\nfunc foo16():\n    pass\nfunc foo17():\n    pass\nfunc foo18():\n    pass\nfunc foo19():\n    pass\nfunc foo20():\n    pass\nfunc foo21():\n    pass\n] - AttributeError: 'Tree' object has no attribute 'line'
FAILED tests/linter/test_executable.py::test_valid_file_no_config - AssertionError: assert 1 == 0
FAILED tests/linter/test_executable.py::test_valid_file_w_config - AssertionError: assert 1 == 0
FAILED tests/linter/test_executable.py::test_pretty_printing_unexpected_token - assert 'Traceback' not in "Traceback (...ansformer'\n"
FAILED tests/parser/test_executable.py::test_parsing_valid_files_succeeds - AssertionError: assert 1 == 0
FAILED tests/parser/test_executable.py::test_pretty_printing_valid_files_succeeds - AssertionError: assert 1 == 0
FAILED tests/parser/test_executable.py::test_pretty_printing_unexpected_token - assert 'Traceback' not in "Traceback (...ansformer'\n"
================= 108 failed, 189 passed, 213 skipped in 9.74s =================
```
