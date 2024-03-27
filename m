From: "jalbstmeijer" <jalbstmeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install generated boot.initrd.secrets not working with nixos-rebuild build-vm
Date: Wed, 27 Mar 2024 20:32:17 +0000
Message-ID: <246835.c2023930560@nixpkgs.nixlore.dev>
In-Reply-To: <246835@nixpkgs.nixlore.dev>
References: <246835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246835#issuecomment-2023930560
X-GitHub-Login: jalbstmeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested "nixos-rebuild build-vm-with-bootloader  --flake '.#' ".

Process seems a lot slower, hangs a while at
```
[1/0/3 built] building nixos-disk-image: [    4.131149] random: crng init done
```
and then fails with

```
error: builder for '/nix/store/wh0ikidl3swjfm36xddi19982qpjhs9b-nixos-disk-image.drv' failed with exit code 1;
       last 10 log lines:
       > Copied "/nix/store/dzp7d4k1d94s1x49p9171mvcsfyxr7bj-systemd-254.6/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/systemd/systemd-bootx64.efi".
       > Copied "/nix/store/dzp7d4k1d94s1x49p9171mvcsfyxr7bj-systemd-254.6/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/BOOT/BOOTX64.EFI".
       > ⚠️ Mount point '/boot' which backs the random seed file is world accessible, which is a security hole! ⚠️
       > ⚠️ Random seed file '/boot/loader/.#bootctlrandom-seed241a80be74808f37' is world accessible, which is a security hole! ⚠️
       > Random seed file /boot/loader/random-seed successfully written (32 bytes).
       > Successfully initialized system token in EFI variable with 32 bytes.
       > Created EFI boot entry "Linux Boot Manager".
       > cp: cannot stat '/crypto_keyfile.bin': No such file or directory
       > failed to create initrd secrets!
       > [   12.949827] reboot: Power down
       For full logs, run 'nix log /nix/store/wh0ikidl3swjfm36xddi19982qpjhs9b-nixos-disk-image.drv'.
error: 1 dependencies of derivation '/nix/store/crd3rq4gxvaybykxbvg9cgbx1hlw3x12-run-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/krqhyby5z3i3jqws706m3ixb0fbx4qhd-nixos-vm.drv' failed to build

```
