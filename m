From: "xenia-foxtrot" <xenia-foxtrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] virtualization: Add enable options for amazon modules.
Date: Sun, 30 May 2021 01:54:54 +0000
Message-ID: <124925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124925
X-GitHub-Login: xenia-foxtrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change allows the amazon modules in the virtualization directory to be added to the main module list, and enabled like any other module, while preserving backwards compatibility. For new configuration, this allows the user to create configs which toggle the settings specific for EC2 instances -- for example, using a command-line option -- which provides greater flexibility.

This change also adds a toggle for enabling serial TTYs on ec2 instances, as EC2 allows admins to connect to their instances using serial tty for recovery purposes.

My main motivation for this change was that I wanted to be able to test my configuration.nix for an EC2 instance locally before deploying it.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124925
base-commit: b5d9ab3f1cb527cefd94f7e3e52f0cabd19f4772
