From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] yubikey-manager: 3.1.2 -> 4.0.1
Date: Wed, 07 Apr 2021 12:31:44 +0000
Message-ID: <118725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118725
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update YubiKey Manager CLI to v4.0.1.

###### Things done

- Updated Python package `fido2` to v0.9.1.
- Adapt Python package `aws-adf` to the new `fido2` version.
- Pinned `fido2` to v0.8.1 for Python package `solo-python` as it [does not support >=0.9.0](https://github.com/solokeys/solo-python/issues/110).
- Updated `yubikey-manager` to `v4.0.1`.

I tested `yubikey-manager` on macOS 11.2.3 with a YubiKey 5C.

The import check for `solo.cli` for package `solo-python` fails on macOS. This seems, however, unrelated to the changes of this PR as a `nix build -L nixpkgs#python3Packages.solo-python --rebuild` results in the same error. NixOS on x86_64 works fine.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118725
base-commit: c50e680b03adecae01fdd1ea4e44c82e641de0cf
