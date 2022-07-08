From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: unbreak on aarch64-darwin
Date: Fri, 08 Jul 2022 17:50:39 +0000
Message-ID: <176153.c1179232378@nixpkgs.nixlore.dev>
In-Reply-To: <176153@nixpkgs.nixlore.dev>
References: <176153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176153#issuecomment-1179232378
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git bisect says cdaaedd8078e08fe94a43360e88d201f2d1716a1 `python3Packages.uvloop: unbreak on aarch64-darwin` broke `python3Packages.uvloop` tests of `x86_64-linux` in `staging`:
```
$ nix build -f. python3Packages.uvloop -L
...
python3.10-uvloop> ImportError while importing test module '/build/tmp.aOPm7aVNM7/tests/test_tcp.py'.
python3.10-uvloop> Hint: make sure your test modules/packages have valid Python names.
python3.10-uvloop> Traceback:
python3.10-uvloop> /nix/store/ddhcwc8k9ma093n5vlpa9l617p4q2cax-python3-3.10.5/lib/python3.10/importlib/__init__.py:126: in import_module
python3.10-uvloop>     return _bootstrap._gcd_import(name[level:], package, level)
python3.10-uvloop> tests/test_tcp.py:14: in <module>
python3.10-uvloop>     from OpenSSL import SSL as openssl_ssl
python3.10-uvloop> E   ModuleNotFoundError: No module named 'OpenSSL'
```
