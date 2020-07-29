From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] LottieConverter: init at r0.1.1 & rlottie: init at v0.1
Date: Wed, 29 Jul 2020 22:13:51 +0000
Message-ID: <94197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94197
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for this change

According to the [source of mautrix-telegram](https://github.com/tulir/mautrix-telegram/blob/master/mautrix_telegram/util/tgs_converter.py#L36), this binary (and indirectly `rlottie` as a library) is required to convert animated telegram stickers to a different format. As `mautrix-telegram` has a module (#63589 ) in unstable, it would make sense to care for this feature.

I'm unsure whether the derivation for `rlottie` is written correctly. The cmake script seems a bit broken, as most variables are not used. It also has a very mixed license usage (from MIT over custom unfree licenses), so I was unsure whether I should list all of them, and went the most restrictive path.
LottieConverter has its license written in the code file.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94197
base-commit: 65539ae904183e1a939f149673f6f734c4ff8386
