From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] tpm2-abrmd: 2.2.0 -> 2.3.2
Date: Tue, 16 Jun 2020 11:25:12 +0000
Message-ID: <90599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90599
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update of the TPM2 userspace resource manager (`abrmd`). This was originally professionally delayed(TM) by me in #74665. This is a later version and actually works, hence fixes #74665.

It turns out that the upgrade from 2.2.0 indeed breaks the resource manager, as it fails to load the `device` TCTI from tpm2-tss.

In a debugging effort, tpm2-tss was also upgraded to the latest version. As this was only tested using this specific version of tpm2-tss (and incompatibilities have traditionally been an issue with the TPM2 software stack for me) I'd kindly request to wait for #90595 to be merged first. Accordingly, this PR is based on the commits of #90595.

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

###### nixpkgs-review pr 90599

Result of `nixpkgs-review pr 90599` [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:
- discover

- fwupd

- gnome-firmware-updater

- gnome3.gnome-software

- tpm2-abrmd

- tpm2-pkcs11

- tpm2-tools

- tpm2-tss

@JohnAZoidberg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90599
base-commit: 9954d5a583c14ce81ebdeb4f9ea456a6bdd82d9f
