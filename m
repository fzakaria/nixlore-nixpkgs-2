From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] apple_sdk_11_0: generate frameworks.nix
Date: Sat, 15 Oct 2022 20:46:27 +0000
Message-ID: <196197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196197
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is an attempt to generate `frameworks.nix` using the Swift compiler. Via `swiftc -scan-dependencies`, the compiler outputs JSON we can easily consume. A script runs this on a very simple Swift module that does just `import SomeFramework`, for every framework in the input SDK.

This PR is currently split in four commits:

- The first commit adds just the script.
- The second commit replaces `frameworks.nix` with a generated version. Dependencies that would've been removed in this process were added back as manual overrides in `apple_sdk.nix`.
- The third commit fixes circular references in the Nix expression by removing some of the manual overrides.
- The fourth commit slightly changes the way we unpack the macOS SDK, so that we preserve all files. This is really just `SDKSettings.{plist,json}`, there wasn't much else missing, but those files happen to be essential for the Swift compiler to work with the SDK as downloaded by Nix.

This successfully builds stdenv. I also tested `swift`, in order to run the script itself. As an extra check, I also built `mpv`, which worked after a partial revert of #211864 (currently only on staging), and after adding an Accelerate framework dependency (but it appears mpv is similarly broken on master). Especially mpv also uses rust, gfortran, python and a whole bunch of things in its build closure, so I think that makes this decently tested?

###### Things done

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/196197
base-commit: 40f325ef83f7f9a5ef1e9779a38746716dfbfc97
