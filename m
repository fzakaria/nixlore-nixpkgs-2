From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Wed, 02 Feb 2022 16:42:46 +0000
Message-ID: <157862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Progress toward #71398. Builds on #150286, #150595, #156747, #156809, #156828.

###### Things done

@NixOS/darwin-maintainers I'm struggling with getting the final build of this to link and load correctly, though all the dependencies should finally be fixed. Even after fully disabling all of the `makeWrapper` work on darwin, I'm still getting mired down by being unable to get the dylibs to load. Pasting the end result here since building this derivation takes a while.

Any suggestions would be MUCH appreciated.
```
$ /nix/store/fcr2r0dihgkqid9jv2c226k8jcpfvw1q-qgis-unwrapped-3.22.3/QGIS.app/Contents/MacOS/QGIS  
dyld[39783]: Library not loaded: @executable_path/lib/libqgis_app.3.22.3.dylib
  Referenced from: /nix/store/fcr2r0dihgkqid9jv2c226k8jcpfvw1q-qgis-unwrapped-3.22.3/QGIS.app/Contents/MacOS/.QGIS-wrapped
  Reason: tried: '/nix/store/fcr2r0dihgkqid9jv2c226k8jcpfvw1q-qgis-unwrapped-3.22.3/QGIS.app/Contents/MacOS/lib/libqgis_app.3.22.3.dylib' (not a mach-o file), '/usr/local/lib/libqgis_app.3.22.3.dylib' (no such file), '/usr/lib/libqgis_app.3.22.3.dylib' (no such file)
[1]    39783 abort      
➜  lib ls -al /nix/store/fcr2r0dihgkqid9jv2c226k8jcpfvw1q-qgis-unwrapped-3.22.3/QGIS.app/Contents/MacOS/lib 
total 26624
dr-xr-xr-x  9 root  wheel       288 Dec 31  1969 .
dr-xr-xr-x  8 root  wheel       256 Dec 31  1969 ..
-r-xr-xr-x  1 root  wheel  13502764 Dec 31  1969 .libqgis_app.3.22.3.dylib-wrapped
-r-xr-xr-x  1 root  wheel    115896 Dec 31  1969 .libqgispython.3.22.3.dylib-wrapped
-r-xr-xr-x  1 root  wheel      2485 Dec 31  1969 libqgis_app.3.22.3.dylib
lrwxr-xr-x  1 root  wheel        24 Dec 31  1969 libqgis_app.dylib -> libqgis_app.3.22.3.dylib
-r-xr-xr-x  1 root  wheel      2487 Dec 31  1969 libqgispython.3.22.3.dylib
lrwxr-xr-x  1 root  wheel        26 Dec 31  1969 libqgispython.dylib -> libqgispython.3.22.3.dylib
dr-xr-xr-x  5 root  wheel       160 Dec 31  1969 qgis
```
- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/157862
base-commit: ea4c1ff1fe96edb822fd4039d7ba8d805d6fd517
