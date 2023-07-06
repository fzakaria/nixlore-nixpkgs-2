From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/oci-containers: make systemd service pre-start extensible
Date: Thu, 06 Jul 2023 11:36:33 +0000
Message-ID: <241908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241908
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
We were setting the systemd pre-start script through the systemd.services.<name>.preStart NixOS option. This option uses a string containing the pre-start script as input.

In some scenarios, you want to extend this script to perform some additional actions before launching a container.

At the moment, your only option is to mkForce the pre-start string and rewrite a preStart script from scratch. Potentially vendoring the Nixpkgs pre-start script in your custom pre-start script. (you can also create a new service unit in charge of running the custom pre-start and create a dependency link between the units, but that's also sub-optimal).

The systemd.services.<name>.serviceConfig.ExecStartPre NixOS option gives us a better way to extend a pre-start script. Instead of being a simple script, this option can be a list of scripts. The NixOS module system then merges the multiple list declarations instead of overriding them. Meaning that if we use this ExecStartPre option, we can trivially extend the exec-start script: just add the custom script in the systemd service override and you're done.

ExecStartPre behaves a tiny bit differently from preStart. Instead of expecting a string containing a script, it expects a path pointing to a script. We take advantage of this API change to check the pre-start script with shellCheck via the pkgs.writeShellApplication function.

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/241908
base-commit: f5c83c7086e339d4f916ff5763a742e92f16ca7d
