From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sublime-merge: askpass bug fix
Date: Wed, 17 Jun 2020 18:19:50 +0000
Message-ID: <90685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90685
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace ssh-askpass-sublime executable from sublime-merge that is incompatable with the nix package wrapper. Fixes NixOS/nixpkgs#88600

###### Motivation for this change
Sublime merge has it's own askpass program that is used when pushing/pulling from a git repo using an ssh key with a passphrase and no ssh-agent. Currently the askpass program doesn't work (askpass dialog is never shown) due to it's custom functionality requiring it to pass a custom argv[0] argument to the sublime-merge binary which doesn't work because of the wrapper bash script added by the Nix build process to set various environment variables needed for it to run.

###### Things done
I've replaced the askpass program that is distributed with sublime-merge with a simple bash script that has equivalent functionality and works properly with the Nix package.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90685
base-commit: 8a3547afe972bffd6bb912bc22940bc8bfa80b12
