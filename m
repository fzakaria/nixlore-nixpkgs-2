From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernelPackages.ena: 2.3.0 -> 2.4.1
Date: Wed, 17 Feb 2021 04:37:01 +0000
Message-ID: <113365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113365
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Release notes: https://github.com/amzn/amzn-drivers/blob/master/kernel/linux/ena/RELEASENOTES.md#r241-release-notes

I found that I was not able to nixos-rebuild with `boot.kernelPackages = pkgs.linuxPackages_latest` on AWS with `imports = [ <nixpkgs/nixos/modules/virtualisation/amazon-image.nix> ];`

 - (a) with 20.09 (which pulled in `ena-2.2.11-5.10.15`); or
 - (b) with 20.09 after cherry-picking #107008 (which pulled in `ena-2.3.0-5.10.15`)

Perhaps this should be backported to 20.09 and the `broken` bit (https://github.com/NixOS/nixpkgs/blob/08327493801e12217891826604c2812e7f48eb28/pkgs/os-specific/linux/ena/default.nix#L40) should be unset on 20.09 as well.

With this change applied on top of 20.09, I was able to boot on AWS with linuxPackages_latest.

Also thanks to @samueldr who helped me get this running.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/113365
base-commit: 6fa4ecd56f9611e306ba430c80e51c68f2e5ea70
