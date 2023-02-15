From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2023-02-15
Date: Wed, 15 Feb 2023 16:57:44 +0000
Message-ID: <216499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216499
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- workflow docs: https://nixos.org/manual/nixpkgs/unstable/#submitting-changes-commit-policy
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-small/tested
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next
  https://hydra.nixos.org/jobset/nixos/staging-next-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/214010

- - - 
##### Mass breakages
(will be edited in future)
- [x] `python3Packages.aiohttp` fail tests
  On `*-linux` at least.  [aarch64 log](https://hydra.nixos.org/log/sgg5yj8nlyy46qghd03ysymnm7473pwl-python3.10-aiohttp-3.8.3.drv); I did x86_64 locally with the same three tests reported.
  https://github.com/NixOS/nixpkgs/pull/216499/commits/720a248b4479e7748e942fe1b28d3684bd5baaff
- [x] `libdeflate` on `x86_64-darwin` (only)
  https://github.com/NixOS/nixpkgs/pull/216181#issuecomment-1435510711
  #217067
- [x] `ruby_3_0` on `*-darwin` (only)
  [aarch64](https://hydra.nixos.org/build/209780455), same for x86_64 locally.
  #217024
- [x] `ibus` (linux)
  https://hydra.nixos.org/build/209900957  https://hydra.nixos.org/build/209896970
  maintainers: `@ttuegel` `@yanalunaterra`
- [x] `python3Packages.uvloop` on x86_64-darwin (some test failure)
  https://hydra.nixos.org/build/209939576
- [x] `haskellPackages.gi-harfbuzz` ~waiting for upstream~:
  https://github.com/haskell-gi/haskell-gi/issues/396#issuecomment-1439131270
  https://github.com/NixOS/nixpkgs/pull/217111#issuecomment-1445305991
  
Current regression list (detailed):
  https://hydra.nixos.org/eval/1791068?compare=1791059#tabs-now-fail

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216499
base-commit: 3d0de0e8c81d097c7bed0e482f47e24089df8ff9
