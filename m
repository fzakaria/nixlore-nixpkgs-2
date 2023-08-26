From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install python-ldap with pip
Date: Sat, 26 Aug 2023 07:23:45 +0000
Message-ID: <205072.c1694210736@nixpkgs.nixlore.dev>
In-Reply-To: <205072@nixpkgs.nixlore.dev>
References: <205072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205072#issuecomment-1694210736
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. installed virtualenv openldap and cyrus_sasl (as they are dependencies in the nix package

is unclear to me. I could install successfully with below `shell.nix`
```nix
{ pkgs ? import <nixpkgs> { } }:

let
  pythonEnv = pkgs.python3.withPackages (ps: with ps; [ ]);
in
pkgs.mkShell {
  packages = [
    pythonEnv
    pkgs.openldap
    pkgs.cyrus_sasl
  ];
}
```
run
1. nix-shell
2. python3 -m venv venv
3. source venv/bin/activate
4. pip3 install python-ldap
```console
(venv)
[nix-shell:/tmp/openldap]$ pip install python-ldap
Collecting python-ldap
  Downloading python-ldap-3.4.3.tar.gz (377 kB)
     ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 377.4/377.4 KB 7.2 MB/s eta 0:00:00
  Installing build dependencies ... done
  Getting requirements to build wheel ... done
  Preparing metadata (pyproject.toml) ... done
Collecting pyasn1-modules>=0.1.5
  Downloading pyasn1_modules-0.3.0-py2.py3-none-any.whl (181 kB)
     ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 181.3/181.3 KB 6.0 MB/s eta 0:00:00
Collecting pyasn1>=0.3.7
  Downloading pyasn1-0.5.0-py2.py3-none-any.whl (83 kB)
     ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ 83.9/83.9 KB 3.2 MB/s eta 0:00:00
Building wheels for collected packages: python-ldap
  Building wheel for python-ldap (pyproject.toml) ... done
  Created wheel for python-ldap: filename=python_ldap-3.4.3-cp310-cp310-linux_x86_64.whl size=321877 sha256=28a500b6893380505cd18402bd65756c7881c0ce72324cf4f67c93829beebbd7
  Stored in directory: /home/alice/.cache/pip/wheels/b5/7e/f4/43c9991f38171cfb199fbc3240bdced6fe260e166c0ef6f1d7
Successfully built python-ldap
Installing collected packages: pyasn1, pyasn1-modules, python-ldap
Successfully installed pyasn1-0.5.0 pyasn1-modules-0.3.0 python-ldap-3.4.3
WARNING: You are using pip version 22.0.4; however, version 23.2.1 is available.
You should consider upgrading via the '/tmp/openldap/venv/bin/python3 -m pip install --upgrade pip' command.
```
