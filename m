From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.poppler-qt5: 0.24.2 -> 21.1.0
Date: Tue, 27 Apr 2021 09:57:56 +0000
Message-ID: <120798.c827479810@nixpkgs.nixlore.dev>
In-Reply-To: <120798@nixpkgs.nixlore.dev>
References: <120798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120798#issuecomment-827479810
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding `pythonImportsCheck = [ "popplerqt5" ];`:
```
Check whether the following modules can be imported: popplerqt5
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/python3.8/importlib/__init__.py", line 127, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1014, in _gcd_import
  File "<frozen importlib._bootstrap>", line 991, in _find_and_load
  File "<frozen importlib._bootstrap>", line 973, in _find_and_load_unlocked
ModuleNotFoundError: No module named 'popplerqt5'
```
After installing there is `result/lib/python3.8/site-packages/popplerqt5.cpython-38-x86_64-linux-gnu.so`. Why is it not finding the module?

`frescobaldi -V` outputs
```
Frescobaldi: 3.1.1
Extension API: 0.9.0
Python: 3.8.9
python-ly: 0.9.7
Qt: 5.15.2
PyQt: 5.15.2
sip: 5.4.0
poppler: 21.2.0
python-poppler-qt: 21.1.0
OS: Linux-5.11.14-x86_64-with-glibc2.2.5
```
so it is loading the popplerqt5 module
