From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Thu, 03 Dec 2020 09:35:54 +0000
Message-ID: <105777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Switches the kernel and initrd compression to zstd on kernels 5.9 and newer.

Also addresses two issues I've had to patch when using `linuxManualConfig`:

1) Adds `zstd` to nativeBuildInputs, it's required if `KERNEL_ZSTD` is enabled. (I think [zstd should be a part of stdenv (refs #101108), just like `bzip2 gzip xz`](https://github.com/NixOS/nixpkgs/issues/101108#issuecomment-735636354) but it's a start.)

2) ~~Certain BPF config options use `bpf_helpers_doc.py` which references `python3` via FHS so it has to be fixed up.~~ 
Used `patchShebang` instead of `sed` to patch a FHS shebang referencing awk.

Closes #101108

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105777
base-commit: d5bc837de65aa7ce09e9e000a1c2051daf2f10df
