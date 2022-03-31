From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Thu, 31 Mar 2022 07:06:47 +0000
Message-ID: <166537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

@bennyandresen @volt  @hlolli @glittershark @babariviere @ericdallo @thiagokokada

Adds two new things:
###### A new update script written in nix

I always wanted to write an update script in nix and chose this derivation. The new script has the following advantages:
- It allows to specify the sources declaratively in the default.nix:
```nix
graalvm17-ce-dev = mkGraal rec {
    config = {
      aarch64-darwin = {
        arch = "darwin-aarch64";
        products = [
          "graalvm-ce"
          "native-image-installable-svm"
        ];
      };
    };
    version = "22.2.0-dev-20220330_2302";
    javaVersion = "17";
    platforms = builtins.attrNames config;
  };
```
This then helps to write tests in the derivation by checking for the supported products:
`lib.optionalString (builtins.any (a: a == "python-installable-svm") platform.products) ''`

- Generates sources per derivation. Updating the sources for `graalvm17-ce` does not update the sources of `graalvm11-ce`.
- Downloads the `.sha256` file of the release source files instead of downloading the whole `.zip/.tar.gz` files and then computing the sha256. This saves time.

###### aarch64-darwin dev build
`aarch64-darwin` is now supported on the dev builds. The new update script allowed me to easily add it. The plan is to only keep the dev builds around until the aarch64-darwin is released to stable upstream because I don't think it is worth maintaining all the dev-builds. But now we could and this is open for discussion.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166537
base-commit: f206f262a4451e71ed8615520ec2b5fbb9e86c02
