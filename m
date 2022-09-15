From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vapoursynth-editor: R19-mod-4 -> 19-mod-5.4
Date: Thu, 15 Sep 2022 04:05:57 +0000
Message-ID: <191268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191268
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Also changes version format, adds version test and mainProgram.

Uses version format that is discussed in https://github.com/NixOS/rfcs/pull/107. Some packages already use it. This should fix the issue that Nix does not show the version correctly.

![Screenshot from 2022-09-15 05-25-45](https://user-images.githubusercontent.com/91113/190311380-1176c9df-1c4a-40d4-ab31-afc6e63ddd1a.png)

I don't know what this program is supposed to do, so please test carefully! The GUI does start.

What needs to be ckecked:

- [ ] Is the commit message correct with the different version formats?
- [ ] I can't run the test. What's wrong?

```
[davidak@gaming:~/code/nixpkgs]$ nix build .#vapoursynth-editor.tests.version --no-link --print-build-logs
error: flake 'git+file:///home/davidak/code/nixpkgs' does not provide attribute 'packages.x86_64-linux.vapoursynth-editor.tests.version', 'legacyPackages.x86_64-linux.vapoursynth-editor.tests.version' or 'vapoursynth-editor.tests.version'
```

- [ ] The mainProgram does not work for nix run. What's wrong?

```
[davidak@gaming:~/code/nixpkgs]$ nix run .#vapoursynth-editor -- --version
error: unable to execute '/nix/store/8sa86nrkyi01s516j0ng43wxwx6zs06k-vapoursynth-editor-19-mod-5.4-with-plugins/bin/vapoursynth-editor': No such file or directory
```

cc maintainer @tadeokondrak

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191268
base-commit: 288a708031cbe396847c89ee4213596242a12520
