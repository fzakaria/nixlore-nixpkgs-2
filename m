From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pykeepass: 4.0.0 -> 4.0.1
Date: Sun, 23 May 2021 09:55:55 +0000
Message-ID: <124122.c846535876@nixpkgs.nixlore.dev>
In-Reply-To: <124122@nixpkgs.nixlore.dev>
References: <124122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124122#issuecomment-846535876
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break gnome-passwordsafe:
```
$ gnome-passwordsafe
Traceback (most recent call last):
  File "/nix/store/sdkbx46iiaqdhq42asbhd1rfcp5sbwfp-gnome-passwordsafe-5.0/bin/..gnome-passwordsafe-wrapped-wrapped", line 48, in <module>
    from passwordsafe.application import Application
  File "/nix/store/sdkbx46iiaqdhq42asbhd1rfcp5sbwfp-gnome-passwordsafe-5.0/lib/python3.8/site-packages/passwordsafe/application.py", line 12, in <module>
    from passwordsafe.main_window import MainWindow
  File "/nix/store/sdkbx46iiaqdhq42asbhd1rfcp5sbwfp-gnome-passwordsafe-5.0/lib/python3.8/site-packages/passwordsafe/main_window.py", line 12, in <module>
    from passwordsafe.create_database import CreateDatabase
  File "/nix/store/sdkbx46iiaqdhq42asbhd1rfcp5sbwfp-gnome-passwordsafe-5.0/lib/python3.8/site-packages/passwordsafe/create_database.py", line 8, in <module>
    from passwordsafe.unlock_database import KeyFileFilter, UnlockDatabase
  File "/nix/store/sdkbx46iiaqdhq42asbhd1rfcp5sbwfp-gnome-passwordsafe-5.0/lib/python3.8/site-packages/passwordsafe/unlock_database.py", line 13, in <module>
    from pykeepass.exceptions import (
  File "/nix/store/7sd2g5rzzjhxc029lyqa5igp7nbgkhh6-python3.9-pykeepass-4.0.1/lib/python3.9/site-packages/pykeepass/__init__.py", line 2, in <module>
    from .pykeepass import PyKeePass, create_database
  File "/nix/store/7sd2g5rzzjhxc029lyqa5igp7nbgkhh6-python3.9-pykeepass-4.0.1/lib/python3.9/site-packages/pykeepass/pykeepass.py", line 16, in <module>
    from lxml import etree
ImportError: cannot import name 'etree' from 'lxml' (/nix/store/z5sfdahas777yzz7q3p1llzdsrr47q2g-python3.9-lxml-4.6.3/lib/python3.9/site-packages/lxml/__init__.py)
```
cc @mvnetbiz
