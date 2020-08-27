From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libtorch-bin: init at 1.6.0
Date: Thu, 27 Aug 2020 17:58:34 +0000
Message-ID: <96488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96488
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

libtorch is available as python3Packages.pytorch.{out,dev}. However, I
think there are several good reasons for also providing upstream's
prebuilt libtorch:

- Upstream has a license to distribute PyTorch with MKL. I benchmarked
  one of my own natural language processing tools and this resulted in
  50% faster CPU inference. We support building with MKL in our
  PyTorch derivation, but that incurs a large build time.
- Upstream also has a license to distribute CUDA with MKL. Again, we
  support CUDA in our derivation, but it requires an expensive PyTorch
  build.
- No build time. This is nice for downstream users when the PyTorch
  derivation is temporarily broken, which is typically only found out
  somewhere during the build.
- Possibly breaks less often than builds of the PyTorch derivation.

Since the same libraries are distributed through PyPi, I would assume
that redistribution is fine. But I can ask upstream if necessary.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96488
base-commit: 5d8dd5c2598a74761411bc9bef7c9111d43d2429
