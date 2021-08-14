From: "gpanders" <gpanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macOS BigSur: libresolv: 'dnsinfo.h' file not found
Date: Sat, 14 Aug 2021 03:53:49 +0000
Message-ID: <134292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134292
X-GitHub-Login: gpanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Attempting to build `libresolv` on MacOS Big Sur on a M1 MacBook Air results in the following:
```
building '/nix/store/zg0q5cz2ncnc2grscnr1aai9n3rcx2d3-libresolv-64.drv'...
unpacking sources
unpacking source archive /nix/store/23pbw6d2bnxdh8wxm7785c8w32p02lgh-libresolv-64.tar.gz
source root is libresolv-64
setting SOURCE_DATE_EPOCH to timestamp 1439419067 of file libresolv-64/res_send.c
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
dns.c:43:10: fatal error: 'dnsinfo.h' file not found
#include <dnsinfo.h>
         ^~~~~~~~~~~
1 error generated.
```
This means that any package that uses libresolv also fails to build (I'm trying to install weechat).

**Steps To Reproduce**

1. Run `nix-build '<nixpkgs>' -A weechat`
2. See error

**Expected behavior**

`libresolv` builds successfully and its dependents also build.

**`nix-env --version` output**

nix-env (Nix) 2.3.15

**Additional context**

MacOS version is 11.3.1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134292
