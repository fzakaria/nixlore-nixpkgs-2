From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openvdb: 9.1.0 -> 10.0.1, refactor for split outputs
Date: Thu, 29 Dec 2022 21:13:29 +0000
Message-ID: <208281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208281
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Change `openvdb` to have a separate dev output, patch up the CMake module, and drop building the static lib. This slightly shrinks the size of the `blender` closure.

Before change:

```
$ nix path-info -rsSh nixpkgs#blender | tail -n1
/nix/store/1j0b0y65n9dlphj2vk0l8bxnsyaj854z-blender-3.3.1                        196.0M    1.4G
```

After change:

```
$ nix path-info -rsSh ~/nixpkgs#blender | tail -n1
warning: Git tree '/home/ciadmin/nixpkgs' is dirty
/nix/store/sw04xlgn6cz2r5w59gqa553dv34d1amr-blender-3.3.1                        196.0M    1.2G
```

After the bump to v10.0.1, size reduction remains:

```
$ nix path-info -rsSh ~/nixpkgs#blender | tail -n1
/nix/store/6jwm0yfqa14q7ngmz4irnrv401lmy7az-blender-3.3.1                        196.1M    1.2G
```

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208281
base-commit: f7f8f2be7bc41ea4eae5bae8a621940d4641cd00
