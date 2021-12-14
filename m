From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Tue, 14 Dec 2021 18:31:36 +0000
Message-ID: <150595.c993864280@nixpkgs.nixlore.dev>
In-Reply-To: <150595@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#issuecomment-993864280
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 6706e4c (and a slightly brittle substituteInPlace inspired by #72249), PR now completes the make step on darwin for `qscintilla-qt5`, though it still fails the python imports check:
```
...
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: PyQt5.Qsci
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/w8lqcsrwlwrvmchj46ph9880w9h4m50a-python3-3.9.6/lib/python3.9/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1030, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1007, in _find_and_load
  File "<frozen importlib._bootstrap>", line 986, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 666, in _load_unlocked
  File "<frozen importlib._bootstrap>", line 565, in module_from_spec
  File "<frozen importlib._bootstrap_external>", line 1173, in create_module
  File "<frozen importlib._bootstrap>", line 228, in _call_with_frames_removed
ImportError: dlopen(/nix/store/wrc59by9az0lglzcm9lm6lbawsjgxy65-python3.9-qscintilla-2.13.1/lib/python3.9/site-packages/PyQt5/Qsci.abi3.so, 0x0002): symbol not found in flat namespace '__ZN10QsciLexerD16staticMetaObjectE'
```
