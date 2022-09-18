From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Sun, 18 Sep 2022 00:02:30 +0000
Message-ID: <191718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
It used to be common for derivations using `wrapType2` to manually extract the contents of an appimage, just so they could reference it in `extraInstallCommands`. With that the risk of duplicated store paths increases, as `wrapType2` would call the same function to extract the appimage but with a potential difference in arguments. It is also just needless boilerplate almost all child derivations had to add.

To fix this problem `extraInstall` is introduced which has a reference to the extracted appimage as function argument, much like `buildFhsUserEnv`s `targetPkgs` does. Usage now looks something like this:
```nix
appimageTools.wrapType2 rec {
  pname = "foo";
  version = "0.1";

  src = fetchurl { ... };

  extraInstall = contents: ''
    cp -r ${contents}/usr/share/icons $out/share
  '';
}
```
Default `extraInstallCommands` are also added to automate stuff pretty much all appimage-based derivations do manually right now:
* Remove the derivations version from the path of the installed binary, `$out/bin/foo-0.1` -> `$out/bin/foo`.
* Install the desktop file, this is required to be bundled with any appimage so we might as well use it.

I've also gone ahead and added a `trace` for the deprecated aliases to `wrapType1` and `extractType1`, so that the end user is aware they're not meant to use those anymore. I would prefer to add them to `top-level/aliases.nix` but it wasnt clear to me how to do that without creating a seperate seperate overlay for `appimageTools`. Feedback would be much appreciated.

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191718
base-commit: b1bc570518808a2d9d15c71487f9f2a541fe26b2
