From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] podman: remove wrapper
Date: Thu, 09 Feb 2023 22:41:46 +0000
Message-ID: <215588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215588
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

trying to get all of the podman functionality to work with the wrapper is becoming more complicated with each release, it isn't sustainable

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

___
```
bin
└── podman
lib
├── systemd
│   ├── system
│   │   ├── podman-auto-update.service
│   │   ├── podman-auto-update.timer
│   │   ├── podman-clean-transient.service
│   │   ├── podman-kube@.service
│   │   ├── podman-restart.service
│   │   ├── podman.service
│   │   └── podman.socket
│   ├── system-generators
│   │   └── podman-system-generator ⇒ ../../../libexec/podman/quadlet
│   ├── user ⇒ ../../share/systemd/user
│   └── user-generators
│       └── podman-user-generator ⇒ ../../../libexec/podman/quadlet
└── tmpfiles.d
    └── podman.conf
libexec
└── podman
    ├── quadlet
    └── rootlessport
share
├── bash-completion
│   └── completions
│       └── podman
│       └── podman-remote
├── fish
│   └── vendor_completions.d
│       ├── podman-remote.fish
│       └── podman.fish
├── systemd
│   └── user
│       ├── podman-auto-update.service
│       ├── podman-auto-update.timer
│       ├── podman-kube@.service
│       ├── podman-restart.service
│       ├── podman.service
│       └── podman.socket
└── zsh
    └── site-functions
        └── _podman
        └── _podman-remote
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215588
base-commit: 4106c7519bff1d14fa5f942da645b3f18d16309e
