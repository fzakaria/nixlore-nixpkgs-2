From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc: if langAda then propagate brokenness from gnatboot
Date: Fri, 20 May 2022 22:18:59 +0000
Message-ID: <173813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173813
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit causes `gcc${version}.meta.broken` to become true if `langAda` and `gnatboot.meta.broken`.  This means that marking any part of the gnatboot chain broken will propagate the broken attribute through the chain of gnat6,gnat9,gnat10,gnat11,gnat12 builds.

This commit does *not* mark any packages as broken.  It simply automates the propagation of brokenness so downstream packages can respond intelligently (e.g. #173808)

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173813
base-commit: 0d69284bafff37ee9bb8dc75be69f84fb8684920
