From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emanote: patch out erroneous runtime deps due to cabal _Path module
Date: Mon, 05 Dec 2022 19:52:50 +0000
Message-ID: <204675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204675
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch emanote static binary's dependencies to remove erroneous references due to Cabal *_Path modules.

Reduces closure size for static executable reported by `nix path-info -S ./result` from 5643632280
 to 570510096

- Follow-up to https://github.com/NixOS/nixpkgs/pull/199442

## What I did:

- Duplicated https://github.com/NixOS/nixpkgs/pull/86194 but for emanote
- Added extra deps shown by `nix-tree ./result` to the list of disallowed packages (pandoc, warp).
- Noted smaller closure size
- Removed overrides until the closure got big again.
 
![b7e](https://user-images.githubusercontent.com/14615/205730268-76dff269-a2a6-493a-801b-98d5b32a738f.jpg)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/204675
base-commit: 929771b9ed06bc8405647267101fb75dec43cc03
