From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] file: 5.40 -> 5.41
Date: Sun, 24 Oct 2021 09:48:43 +0000
Message-ID: <142447.c950293752@nixpkgs.nixlore.dev>
In-Reply-To: <142447@nixpkgs.nixlore.dev>
References: <142447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142447#issuecomment-950293752
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims this update broke `python3Packages.python_magic` tests (some minor assertion wibble):

```
$ nix build -f. python3Packages.python_magic
...
python3.9-python-magic> FAIL: test_mime_types (__main__.MagicTest)
python3.9-python-magic> ----------------------------------------------------------------------
python3.9-python-magic> Traceback (most recent call last):
python3.9-python-magic>   File "/build/source/test/test.py", line 92, in test_mime_types
python3.9-python-magic>     self.assert_values(m, {
python3.9-python-magic>   File "/build/source/test/test.py", line 53, in assert_values
python3.9-python-magic>     self.assertIn(value, expected_value)
python3.9-python-magic> AssertionError: 'application/x-bytecode.python' not found in ('application/octet-stream', 'text/x-bytecode.python')
```
