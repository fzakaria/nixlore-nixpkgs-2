From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] emacs: allow overriding version argument
Date: Wed, 28 Dec 2022 09:20:58 +0000
Message-ID: <208079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208079
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Description of changes
This allows one to use .override to change the version as it's being used in the derivation builder function, not just as a final derivation property (which would be .overrideAttrs). The version argument is used to determine other aspects of the final build, like which patches to apply: if you pass in a newer source (which you /can/ do using .overrideAttrs), the derivation builder won't know that and will still give you the patches for the older source.

Example of what you would want to do:
```nix
pkgs.emacs.overrideAttrs (_: {
  version = "30.0-git";
  src = latest-emacs-src-from-master;
})
```
That will override the ‘version’ property on the derivation (good) but it won't override the ‘version’ argument as used by the rest of the file, notably the patch selection's if-guard. So you'll end up with a failed patch.

Example of what you can do after this patch has been applied to nixpkgs:
```nix
pkgs.emacs.override ({
  version = "30.0-git";
}).overrideAttrs (_: {
  src = latest-emacs-src-from-master;
})
```
Edit: to clarify: you still can't do a single overrideAttrs, although as I understand it, you never can: that's for derivation attributes not function arguments. WIth this patch, at least you can override the function argument separately to achieve the same effect.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/208079
base-commit: f9e4224c803741f4f25be22a52af4c8643378ec8
