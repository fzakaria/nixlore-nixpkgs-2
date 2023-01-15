From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] R: Adding MKL support
Date: Sun, 15 Jan 2023 20:41:22 +0000
Message-ID: <210977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210977
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds option to build R to use oneMKL's BLAS and LAPACK. See:
- [Using oneMKL with R](https://www.intel.com/content/www/us/en/developer/articles/technical/using-onemkl-with-r.html)
- [Extending R with Intel MKL](https://www.intel.com/content/www/us/en/developer/articles/technical/extending-r-with-intel-mkl.html)
- [R Admin's Intel MKL Section](https://cran.r-project.org/doc/manuals/r-release/R-admin.html#MKL)

After building, you can verify oneMKL is active with ldd:
```
➜ ldd /nix/store/57hxm6piknq4b1rxxg1hka92a7ylxp3p-R-4.2.2/lib/R/lib/libR.so
	linux-vdso.so.1 (0x00007fffb17a8000)
	libmkl_gf_lp64.so.1 => /nix/store/77z026cccvjwgmm2ns06045grfijczp6-mkl-2021.1.1.52/lib/libmkl_gf_lp64.so.1 (0x00007f5d72a00000)
	libmkl_gnu_thread.so.1 => /nix/store/77z026cccvjwgmm2ns06045grfijczp6-mkl-2021.1.1.52/lib/libmkl_gnu_thread.so.1 (0x00007f5d70c00000)
	libmkl_core.so.1 => /nix/store/77z026cccvjwgmm2ns06045grfijczp6-mkl-2021.1.1.52/lib/libmkl_core.so.1 (0x00007f5d68c00000)
...
```
@alexvorobiev @jbedo @bhipple

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210977
base-commit: 7d3f7637c6a0ac08f953ed940449f6ca4cf4d5fb
