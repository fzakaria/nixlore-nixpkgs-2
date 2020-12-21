From: "kneitinger" <kneitinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/fprintd: option to inhibit PAM rule creation
Date: Mon, 21 Dec 2020 12:45:02 +0000
Message-ID: <107320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107320
X-GitHub-Login: kneitinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Currently, `security.pam.services.<name>.fprintAuth`'s default value is the value of `services.fprintd.enable`.

Since many fingerprint readers are located on laptops in such a way that they may be inaccessible when the laptop lid is closed, it is tedious to undo this default for commonly used services such as `sudo`, while keeping occasional services like login or screen lockers.

This commit adds the `services.fprintd.global` (default: `true`), that prevents fprintd PAM rules from being created for every service.  By having a default value of `true`, every user's current configs will behave identically to before if they choose to not set this option.

Example:
```
# fprintd is installed, and *can* be used, but isn't by default
$ grep fprint /etc/nixos/configuration.nix
services.fprintd.enable = true;
services.fprintd.global = false;
$ sudo ls
[sudo] password for kyle:

# fprintd is installed, disabled for services by default, but enabled for sudo
$ grep fprint /etc/nixos/configuration.nix
services.fprintd.enable = true;
services.fprintd.global = false;
security.pam.services.sudo.fprintAuth = true;
$ sudo ls
<fingerprint prompt>

# current configuration behavior is unaffected by this change
$ grep fprint /etc/nixos/configuration.nix
services.fprintd.enable = true;
$ sudo ls
<fingerprint prompt>
```
###### Things done
- Added `global` (for lack of a more creative name...suggestions?) option to `services.fprint`
- Cleaned up formatting of `services/fprintd.nix`
- Corrected bug with `package` override only being honored in one reference.

---

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107320
base-commit: 4aa87cfa367c6986bccd8f30553ddd629847c12f
