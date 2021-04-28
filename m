From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [20.09] nvidia-x11: 455.38 -> 455.45.01 and stable marked broken with kernel >= 5.11
Date: Wed, 28 Apr 2021 04:06:01 +0000
Message-ID: <120972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120972
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Resolves #114075

(cherry picked from commit a68a0bc)

Reason: compiling with linuxPackages_5_10 package fails with nvidia
455.38 driver.

* 455.45 introduced support for kernel 5.9 and 5.10
    * Previous versions will fail to compile due to "get_dma_ops" being
      refactored to a different include in kernel 5.10
        * "get_dma_ops" in kernel 5.9 tree: https://elixir.bootlin.com/linux/v5.9.16/A/ident/get_dma_ops
        * "get_dma_ops" in kernel 5.10 tree: https://elixir.bootlin.com/linux/v5.10/A/ident/get_dma_ops
    * Relevant Gentoo issue: https://bugs.gentoo.org/755722#c2
    * Release Highlights: https://www.nvidia.com/Download/driverResults.aspx/166883/en-us

Additionally, marks `stable` as broken if kernel package version selected is >= 5.11 due to lack of support for the 5.11 kernel tree in the nvidia 455.XX driver releases

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 120972"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120972
base-commit: 7482d1b568e6eb1a9b0bf44842e0c4453ba8eb47
