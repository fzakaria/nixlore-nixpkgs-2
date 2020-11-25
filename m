From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/chrony: systemd service hardening
Date: Wed, 25 Nov 2020 22:27:24 +0000
Message-ID: <104944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104944
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The service can successfully work with more systemd sandboxing
in place. Changing `ProtectSystem` from `full` to `strict` makes
the entire filesystem read-only, with the exception of two
directories listed under `ReadWritePaths`. Many other sandbox
options added as well, unfortunately I couldn't source them
from the project itself as they only provide a very basic
systemd service template.

The `/var/run/chrony` path is compiled in the `chronyd` binary,
as well as in the `chronyc` client. This is why I am not referencing it for anything else other than `ReadWritePaths`.

I've been running this config for a while and it seems stable.

###### Motivation for this change

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104944
base-commit: 892f9b63c862fa30162b3d9830f7647fb681a6e4
