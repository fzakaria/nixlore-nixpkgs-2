From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beancount-black fails to build
Date: Sun, 29 Jan 2023 22:12:03 +0000
Message-ID: <213458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213458
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build .#beancount-black`

### Build log
```
=========================== short test summary info ============================
FAILED tests/test_formatter.py::test_format_date_directive[column_widths5-1970-01-01  balance     Assets:Bank  12.3>
FAILED tests/test_main.py::test_main[simple.bean-simple.bean] - AttributeError: 'Tree' object has no attribute 'val>
FAILED tests/test_main.py::test_main[cost_and_price.bean-cost_and_price.bean] - lark.exceptions.UnexpectedToken: Un>
FAILED tests/test_main.py::test_main[sections.bean-sections.bean] - lark.exceptions.UnexpectedToken: Unexpected tok>
FAILED tests/test_main.py::test_main[column_width.bean-column_width.bean] - AttributeError: 'Tree' object has no at>
FAILED tests/test_main.py::test_main[txn.bean-txn.bean] - AttributeError: 'Tree' object has no attribute 'value'
========================= 6 failed, 29 passed in 2.28s =========================
```

Full build log: https://gist.github.com/kilianar/14483781791eb85039adb81bb24d055a

### Additional context
This error occurs because the version of [beancount-parser](https://github.com/LaunchPlatform/beancount-parser) in nixpkgs is 0.1.23 and `beancount-black` requires a prior version. Setting `doCheck = false;` resolves the build error but leads to a runtime error that crashes the program. There is an [upstream issue](https://github.com/LaunchPlatform/beancount-black/issues/8) but they seem to be rather unresponsive. 

Everything does work as intended when the version of `beancount-parser` is manually pinned to 0.1.21.


### Notify maintainers
@ambroisie

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213458
