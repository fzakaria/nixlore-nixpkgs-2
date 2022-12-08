From: "mmequignon" <mmequignon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to install python-ldap with pip
Date: Thu, 08 Dec 2022 00:17:29 +0000
Message-ID: <205072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205072
X-GitHub-Login: mmequignon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kind of struggle installing python-ldap with pip.
I think I'm doing something wrong, but no idea what.
I could use some help, to understand how to find out what is missing.
Thanks!

### Steps To Reproduce
1. installed virtualenv openldap and cyrus_sasl (as they are dependencies in the nix package https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/development/python-modules/ldap/default.nix#L18)
2. virtualenv venv
3. source venv/bin/activate
4. pip install python-ldap

### Build log
```
  [...]
  gcc -pthread -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -DHAVE_SASL -DHAVE_TLS -DLDAPMODULE_VERSION=3.4.3 "-DLDAPMODULE_AUTHOR=python-ldap project" "-DLDAPMODULE_LICENSE=Python style" -IModules -I/home/matthieu/venv/include -I/nix/store/1ysgjyccxgjwbhxjs8m3wgngc6ky6sdi-python3-3.7.13/include/python3.7m -c Modules/LDAPObject.c -o build/temp.linux-x86_64-cpython-37/Modules/LDAPObject.o
  Dans le fichier inclus depuis Modules/LDAPObject.c:3:
  Modules/common.h:15:10: erreur fatale: lber.h : No such file or directory
     15 | #include <lber.h>
        |          ^~~~~~~~
```
### Maintainers

Maybe @ajs124 or @dasJ?
(sorry if I pinged the wrong people)

### Additional context

Tried to find out what is the required package here, looks like openldap is the right one.
```
matthieu@nuxstation in ~ nix-locate --top-level lber.h 
openldap.dev                                     15,311 r /nix/store/c65ig3byambvwahbz2s0jl3yzr4n00sv-openldap-2.4.58-dev/include/lber.h
```
As an additional context, we all are working with pip in my company, and it makes things easier to do so as well.

### Metadata
```console
matthieu@nuxstation in ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.50, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337975.eabc3821918"`
 - channels(matthieu): `"home-manager-21.11, nixpkgs-unstable-23.05pre432461.a5f661b80e4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205072
