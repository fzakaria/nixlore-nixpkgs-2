From: "utybo" <utybo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git-credential-manager: init at 2.0.785
Date: Sat, 24 Sep 2022 21:37:49 +0000
Message-ID: <192829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192829
X-GitHub-Login: utybo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

[Git Credential Manager](https://github.com/GitCredentialManager/git-credential-manager) (GCM) allows you to easily use various Git hosting provides over HTTPS with MFA support. This is bundled in the Windows distribution of Git and provides a good experience, with a GUI for logging into GitHub, GitLab (incl. custom GitLab instances), etc.

Note: this package requires setup on the Git side and you'll need to do one of the following:

- run `git-credential-manager-core configure`, which will edit your git configuration. This is probably not the best way to do it since the git config will have a reference to the nix store that will break if GCM is updated.
- if using home-manager, you can use this snippet (will only work if/when git-credential-manager gets available in nixpkgs):
```nix
programs.git = {
  enable = true;
  # ...
  extraConfig = {
    credential = {
      credentialStore = "secretservice";
      helper = "${pkgs.git-credential-manager}/bin/git-credential-manager-core";
    };
  };
};
```
(For testing this right now, you can hardcode the nix store path).

![image](https://user-images.githubusercontent.com/5175705/192119531-6a749efb-c86b-4efa-b3ab-6fcc6ba6d9e6.png)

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192829
base-commit: f2ea9a9fcd41b65651fd89c1b9198798f4362f66
