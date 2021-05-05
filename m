From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sd_image_raspberrypi4: Remove, as planned initially
Date: Wed, 05 May 2021 20:35:07 +0000
Message-ID: <121834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121834
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The replacement is the generic AArch64 image.

From there, you can customize an image that works better for your
needs, if need be.

###### Motivation for this change

 * https://github.com/NixOS/nixpkgs/pull/68265#issuecomment-536054351

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I tested this on top of [master, #121450, #121720], but really only #121720 brings any changes to the SD image, and the only change relevant here is USB support in stage-1. The `vc4` driver for early modesetting was already present in the sd image build.

cc @domenkozar (as it might affect your upcoming tutorial somewhat)

This allows us to close #111683 since the vendor-specific image is finally removed. (Though the actual underlying issue still exists, but is not an issue for raspberry pi end-users, or our other SD image builder)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121834
base-commit: a7da21b162998f43c60cf7558cc02a947af0aaa8
