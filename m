From: "LutzCle" <LutzCle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zoom-us 5.6.13632.0328 -> 5.6.16775.0418
Date: Wed, 21 Apr 2021 07:33:45 +0000
Message-ID: <120032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120032
X-GitHub-Login: LutzCle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

zoom-us currently is in a broken state.

Version 5.6.13632.0328 is blocked from participating in calls, and fails with a "please upgrade to the latest version" message. At the same time, [the tar file](https://zoom.us/client/5.6.16775.0418/zoom_x86_64.pkg.tar.xz) that is supposed to be version 5.6.16775.0418 is bit-identical to [the previous version]((https://zoom.us/client/5.6.13632.0328/zoom_x86_64.pkg.tar.xz)).

Thus, no upgrade path to fix the issue is currently available using a tar file.

In consequence, this PR upgrades to the current version using the `.deb` file provided by Zoom for Debian/Ubuntu.

###### Things done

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120032
base-commit: 0425d81848bbe12415f001a1d9915532e99fc899
