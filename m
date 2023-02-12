From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2022-12-29
Date: Sun, 12 Feb 2023 22:03:36 +0000
Message-ID: <208232.c1427144200@nixpkgs.nixlore.dev>
In-Reply-To: <208232@nixpkgs.nixlore.dev>
References: <208232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208232#issuecomment-1427144200
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mediapy update (https://github.com/NixOS/nixpkgs/commit/afc23a5a3b42ce7498743edfb7ffc32d74a78023) seems to have broken it:
```
Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "/build/mediapy-1.1.2/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "/nix/store/abax98471z8fshv4b9p46bkh3lxmpy0z-python3-3.10.9/lib/python3.10/tokenize.py", line 394, in open
    buffer = _builtin_open(filename, 'rb')
FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'
```
Edit: fix: https://github.com/NixOS/nixpkgs/pull/216071
