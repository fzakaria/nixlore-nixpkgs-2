From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kmsxx: 2020-08-04 -> 2020-12-18
Date: Fri, 05 Feb 2021 00:06:17 +0000
Message-ID: <111976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111976
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This build was [broken on hydra](https://nix-cache.s3.amazonaws.com/log/3yc28q0m896xbs4mvv5g3dc7v99hinnr-python3.7-kmsxx-2020-08-04.drv), probably because of a gcc upgrade (?).

I updated to the latest version to pull in fixes for gcc, which switched the build system from cmake -> meson, so that's the cause of most of the churn.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

------------------------

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- kmsxx
- python37Packages.kmsxx
- python38Packages.kmsxx
- python39Packages.kmsxx

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111976
base-commit: 64c12484642a76783c7c5b5e033b1ac76944697d
