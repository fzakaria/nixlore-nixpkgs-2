From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Mon, 09 May 2022 08:36:34 +0000
Message-ID: <172150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes #167528 and several other cases of similarly broken pkg-config files generated with CMake. The case of zxing-cpp was discussed in review comments of #172046.

I tried to patch things in such a way that the build won’t break even once an upstream fix is in place.

Upstream bugs: https://github.com/jiixyj/libebur128/issues/121, https://github.com/libjxl/libjxl/issues/1400, https://github.com/kcat/openal-soft/pull/696, https://github.com/sctplab/usrsctp/issues/662, https://github.com/Mindwerks/wildmidi/issues/236, https://github.com/nu-book/zxing-cpp/issues/335, https://github.com/KhronosGroup/SPIRV-Tools/issues/3905, [openobex#66](https://sourceforge.net/p/openobex/bugs/66/), https://github.com/dirkvdb/ffmpegthumbnailer/issues/215, https://github.com/Matroska-Org/libmatroska/issues/62, [extra-cmake-modules!268](https://invent.kde.org/frameworks/extra-cmake-modules/-/merge_requests/268), https://github.com/Matroska-Org/libebml/issues/97.

I only patched things that I found by grepping the Nix store on my machine, so it’s probable there are many more cases of this problem in CMake build systems. Someone who has access to a full build of Nixpkgs should probably make a systematic review (`rg -g '*.pc' '}//nix' /nix/store` will probably find most cases).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172150
base-commit: 30a882a9041e9f4efaebc0fe986670ca86b202ab
