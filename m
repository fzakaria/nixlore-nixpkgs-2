From: "utsl42" <utsl42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix hardening default for pkgsMusl to reenable -pie
Date: Sat, 24 Oct 2020 22:52:25 +0000
Message-ID: <101606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101606
X-GitHub-Login: utsl42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Found while attempting to fix or work around #101490:

`pkgs/stdenv/generic/make-derivation.nix`
```
 108   │       supportedHardeningFlags = [ "fortify" "stackprotector" "pie" "pic" "strictoverflow" "format" "relro" "bindnow" ];
 109   │       defaultHardeningFlags = if stdenv.hostPlatform.isMusl
 110   │                               then supportedHardeningFlags
 111   │                               else lib.remove "pie" supportedHardeningFlags;
```
makes it _look_ like `-pie` is enabled by default on Musl. But that doesn't work, because the line modified in this change fails to set `NIX_HARDENING_ENABLE`, which causes `pkgs/build-support/cc-wrapper/setup-hook.sh` and `pkgs/build-support/bintools-wrapper/setup-hook.sh` to fall back to:
```
  68   │ : ${NIX_HARDENING_ENABLE="fortify stackprotector pic strictoverflow format relro bindnow"}
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tested building `pkgsMusl.stdenv`. Validated it builds working binaries with -pie enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101606
base-commit: aa7977af2c0468eb4ab91cf9144564a70a1f08c8
