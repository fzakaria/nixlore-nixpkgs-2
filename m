From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openconnect: fix paths to systemd tools in vpnc-script
Date: Thu, 06 May 2021 12:45:42 +0000
Message-ID: <121917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121917
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The vpnc-script looks for a bunch of tools in fixed FHS paths. Since it won’t find them it’ll use the fallback mechanism to update DNS information, which means it’ll just change `/etc/resolv.conf`. This doesn’t work too well with systemd.

There’s also #105020, which this should fix.

###### Things done

- Updated `vpnc-scripts` to the latest version from Git.
- Changed the `vpnc-scripts` build to just install `vpnc-script` and fix the paths in it.
- Changed license to `lgpl21Only` per Robot Robert’s suggestion.
  The license headers in OpenConnect sources have some occurrences of “or later version” but most of them do not contain that text. So, I am assuming the stricter(?) interpretation applies.

Didn’t run `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` since that would build a rather sizable portion of the desktop (GNOME/KDE) world.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121917
base-commit: 7ea6fae80235106e53fbda1cdc7845fe6778381f
