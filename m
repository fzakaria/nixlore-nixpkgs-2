From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.phonemizer: fix build
Date: Tue, 10 May 2022 03:14:55 +0000
Message-ID: <172274.c1121840446@nixpkgs.nixlore.dev>
In-Reply-To: <172274@nixpkgs.nixlore.dev>
References: <172274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172274#issuecomment-1121840446
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get issues using the library but they are unrelated to `phonemizer`
```console
[nix-shell:~/.cache/nixpkgs-review/pr-172274]$ python
Python 3.10.4 (main, Mar 23 2022, 20:25:24) [GCC 11.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from phonemizer import phonemize
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/5gy8339a89dyvc0v0zlg2s0851nivv2z-phonemizer-3.1.1/lib/python3.9/site-packages/phonemizer/__init__.py", line 36, in <module>
    from .phonemize import phonemize  # pylint: disable=unused-import
  File "/nix/store/5gy8339a89dyvc0v0zlg2s0851nivv2z-phonemizer-3.1.1/lib/python3.9/site-packages/phonemizer/phonemize.py", line 30, in <module>
    from phonemizer.backend import BACKENDS
  File "/nix/store/5gy8339a89dyvc0v0zlg2s0851nivv2z-phonemizer-3.1.1/lib/python3.9/site-packages/phonemizer/backend/__init__.py", line 22, in <module>
    from .segments import SegmentsBackend
  File "/nix/store/5gy8339a89dyvc0v0zlg2s0851nivv2z-phonemizer-3.1.1/lib/python3.9/site-packages/phonemizer/backend/segments.py", line 21, in <module>
    import segments
  File "/nix/store/iwdxb7bcs5bk6wb4jgwppyplsn1k25sy-python3.9-segments-2.2.0/lib/python3.9/site-packages/segments/__init__.py", line 1, in <module>
    from segments.tokenizer import Tokenizer, Rules  # noqa: F401
  File "/nix/store/iwdxb7bcs5bk6wb4jgwppyplsn1k25sy-python3.9-segments-2.2.0/lib/python3.9/site-packages/segments/tokenizer.py", line 7, in <module>
    import regex
  File "/nix/store/nxxlxw8j0zr17xjsrs7b67piqs504cxd-python3.9-regex-2022.3.2/lib/python3.9/site-packages/regex/__init__.py", line 1, in <module>
    from .regex import *
  File "/nix/store/nxxlxw8j0zr17xjsrs7b67piqs504cxd-python3.9-regex-2022.3.2/lib/python3.9/site-packages/regex/regex.py", line 419, in <module>
    import regex._regex_core as _regex_core
  File "/nix/store/nxxlxw8j0zr17xjsrs7b67piqs504cxd-python3.9-regex-2022.3.2/lib/python3.9/site-packages/regex/_regex_core.py", line 21, in <module>
    import regex._regex as _regex
ModuleNotFoundError: No module named 'regex._regex'
```
https://github.com/mrabarnett/mrab-regex/issues/413
