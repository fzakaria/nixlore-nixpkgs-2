From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libfido2: split outputs & remove static archive
Date: Thu, 30 Dec 2021 16:33:45 +0000
Message-ID: <152743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152743
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This helps cut down the closure of depending programs by a tiny bit. We
don't need the static library or the binaries in every closure of a
program that depends on the library. We can bring back the static
library as-needed (if needed).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)): the `simple` test still works (there is no fido specific test). `libfido2` is being pulled in as part of the systemd package.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/152743
base-commit: 65a3131950eceef429908dd8d4e750e958868e3e
