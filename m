From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [21.11] docker: 2.10.9 -> 20.10.14 (for glibc 2.34 compatiblity!)
Date: Fri, 29 Apr 2022 11:56:47 +0000
Message-ID: <170900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170900
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

We've hit an issue on our build servers that run Docker on NixOS 21.11. The problem is that the docker 2.10.9 is **incompatible** with glibc 2.34. The symptom is that applications using glibc 2.34 will die with `EPERM` from a `clone3` system call.

Ironically, this prevents new Nix binaries from working. We noticed the issue when even `nix-shell --version` would just die with `Permission denied`.

Information on the issue can be found here:
- https://github.com/actions/virtual-environments/issues/4193 (for context)
- https://github.com/moby/moby/pull/42836
- https://github.com/moby/moby/releases/tag/v20.10.10 (see the Runtime section)

I've backported from master:
- 18d0fe9b696633d58bf6dbc1a6c750a72cabcf27
- b73b40386565750226659adfa4b3d55a1ef99c92
- 3d25f046b39158959e64444da2483ea2b30aad3b
- ae79018c44e9023602a619a4179a8ce30c72b48b

This brings docker to 2.10.14. According to their release notes, this also fixes two security issues:

- [CVE-2021-41190](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2021-41190)
- [CVE-2022-24769](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-24769)

Will mark as ready for review when the tests completed.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170900
base-commit: 837913deb2a4f21cfa8f2cb2f72ba5fae39b7e40
