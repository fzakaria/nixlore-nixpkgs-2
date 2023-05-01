From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: implement PEP 668
Date: Mon, 01 May 2023 15:51:20 +0000
Message-ID: <229166.c1529857464@nixpkgs.nixlore.dev>
In-Reply-To: <229166@nixpkgs.nixlore.dev>
References: <229166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229166#issuecomment-1529857464
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Now run `python3 -c "import numpy" `
>
> the command completes with no output. checking the return code reveals success. It seems at least for some users, `pip install --user` is a valid and lightweight option, compared to heavy options like `venv`. do you have further evidence against `pip install --user`?
```
~ via ஃ via  v3.10.10 via ❄️  impure (shell) 
❯ pip install --user numpy           
Collecting numpy
  Downloading numpy-1.24.3-cp310-cp310-manylinux_2_17_x86_64.manylinux2014_x86_64.whl (17.3 MB)
     ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 17.3/17.3 MB 94.6 MB/s eta 0:00:00
Installing collected packages: numpy
  WARNING: The scripts f2py, f2py3 and f2py3.10 are installed in '/home/raito/.local/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed numpy-1.24.3

[notice] A new release of pip is available: 23.0.1 -> 23.1.2
[notice] To update, run: python3.10 -m pip install --upgrade pip

~ via ஃ via  v3.10.10 via ❄️  impure (shell) took 3s 
❯ python                  
Python 3.10.10 (main, Feb  7 2023, 12:19:31) [GCC 12.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import numpy
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'numpy'
```
On NixOS, so @mweinelt is right. `pip install --user` has no guarantee to work, furthermore, for the packages you mentioned, you are relying on wheels, which, by chance, are working at the moment.
But this is not a good enough guarantee.
