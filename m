From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] EFI improvements for qemu-vm.nix
Date: Sun, 14 Jun 2020 04:29:17 +0000
Message-ID: <90280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90280
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The most user-visible change is that this adds support for `nixos-rebuild build-vm-with-bootloader` on `aarch64-linux`.

Take a look at these commits in order so they make more sense. They were unfortunately not  independently separable into multiple PRs, as the later commits depend on the earlier ones.

These changes also help set the foundation for testing secure boot with systemd-boot properly: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-612722455

I've done the following to test, both on `x86_64-linux` and `aarch64-linux`:
```console
$ nix-build ./nixos/tests/systemd-boot.nix
```
as well as:
```console
$ nix-build ./nixos -A vmWithBootLoader -I nixos-config=./test.nix
$ ./result/bin/run-nixos-vm -nographic -serial stdio -monitor none
```
where `test.nix` is:
```nix
{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  virtualisation.useEFIBoot = true;
}
```
CC @samueldr @lheckemann @flokli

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
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90280
base-commit: e218d2f13c95fca15871ef9e1697ef22e20bddb8
