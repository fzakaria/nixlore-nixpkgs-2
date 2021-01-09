From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sd-image-aarch64-base: extracted from sd-image-aarch64
Date: Sat, 09 Jan 2021 19:29:53 +0000
Message-ID: <108880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108880
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a backwards-compatible change. It extracts a chunk from the `sd-image-aarch64.nix` expression and moves it into `sd-image-aarch64-base.nix` (without modifications).

The new `sd-image-aarch64-base` module does not import "base", and "installable device" profiles. The image is therefore smaller and does not contain passwordless root logins.

###### Motivation for this change

The ability to build a minimal image that can be used directly (avoiding the base profile or the installation device profile).

Without this change, you have to create a local copy of the `sd-image-aarch64.nix` expression (to remove the base profile and installation device profile from imports).

###### Things done

I built and successfully ran images on Raspberry Pi 3 and Raspberry Pi 4 (with a bunch of services, like prometheus and grafana running on them without a problem).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/108880
base-commit: 4b0a2ac72cac7116581ce883ce2f22de08e913cd
