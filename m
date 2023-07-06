From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] [staging] perl: 5.36.0 -> 5.38.0
Date: Thu, 06 Jul 2023 07:58:51 +0000
Message-ID: <241848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241848
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Update `perl` and `perl538` to v5.38.0
  https://metacpan.org/release/RJBS/perl-5.38.0/changes

- Update `perl536` to v5.36.1
  https://metacpan.org/release/SHAY/perl-5.36.1/changes

- Update `perl-cross` to 1.5

- Remove `perl534` and `perl534Packages`

- Set `perldevel` to 5.38.0

Patches:
- Add patches from #225640 by @ck3d to support Module::Build and friends for cross-compilation, modify them to work with 5.38.0
- Update no-sys-dirs patch for 5.38.0
- Only apply HTTP-Tiny patch for 5.36.1, as it is fixed in 5.38.0
- Set `USE_ZLIB_NG=False` for Compress::Raw::Zlib

Related:
- slimserver: replace `perl534Packages` with `perlPackages` (builds - but untested)
- unit: add `perl538` as default, remove `perl534`
- perlPackages.TestWithoutModule: 0.20 -> 0.21
- perlPackages.TestTrap: 0.3.4 -> 0.3.5
- perlPackages.TestSimple13: 1.302183 -> 1.302195
- perlPackages.MIMECharset: 1.012.2 -> 1.013.1
- perlPackages.BKeywords: 1.24 -> 1.26
- perlPackages.XSParseKeyword: 0.25 -> 0.34

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

Build Tests:
- `nix-build -A pkgsCross.aarch64-multiplatform.perlPackages.ModuleBuild` OK
- `nix-build -A pkgsCross.aarch64-multiplatform.perl536Packages.ModuleBuild` OK
- `nix-build -A pkgsCross.aarch64-multiplatform.xdg-utils` OK
- `nix-build -A hydra-unstable` OK
- `nix-build -A convos` OK

---
GitHub: https://github.com/NixOS/nixpkgs/pull/241848
base-commit: 35524da260fbef727fcfe38927ed4a4e6b594ec6
