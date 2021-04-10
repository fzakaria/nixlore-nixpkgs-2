From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apkid: init at 2.1.1, python3Packages.yara-python: init at 4.0.5
Date: Sat, 10 Apr 2021 14:55:33 +0000
Message-ID: <117873.c817149029@nixpkgs.nixlore.dev>
In-Reply-To: <117873@nixpkgs.nixlore.dev>
References: <117873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117873#issuecomment-817149029
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have an idea why? You should disable the package for Python >= 3.9.

The yara-python package does work.
```
[nix-shell:~/.cache/nixpkgs-review/pr-117873]$ python3.9
Python 3.9.2 (default, Feb 19 2021, 13:34:46) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import yara 
>>> rule = yara.compile(source='rule foo: bar {strings: $a = "lmn" condition: $a}')
>>> matches = rule.match(data='abcdefgjiklmnoprstuvwxyz')
>>> matches
[foo]
```
The build of APKiD is failing while running `prep-release.py`:
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/roblabla/.cache/nixpkgs-review/pr-117873/build.nix
builder for '/nix/store/b1zmvvj946br0zz1nfhqdaglsqvhzkcc-python3.9-apkid-2.1.1.drv' failed with exit code 1; last 10 log lines:
  configuring
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  Traceback (most recent call last):
    File "prep-release.py", line 33, in <module>
      from apkid.output import colorize_tag
    File "/build/source/apkid/output.py", line 32, in <module>
      import yara
  ModuleNotFoundError: No module named 'yara'
cannot build derivation '/nix/store/52hrik2w6acxf9dlqxdiydbb1m91fk9l-env.drv': 1 dependencies couldn't be built
```
Is there any chance that the sys.path might be improperly configured when running prep-release.py?
