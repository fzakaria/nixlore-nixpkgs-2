From: "andreoss" <andreoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FileNotFoundError: [Errno 2] No such file or directory: '/boot/efi/nixos'
Date: Mon, 20 Mar 2023 01:06:42 +0000
Message-ID: <222116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222116
X-GitHub-Login: andreoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
/boot is a FAT partition for EFI.
If it is being mounted with `iocharset=utf8`, the following error occurs during `nixos-rebuild switch`
```
Copied "/nix/store/hhp5rgz71srhcpfh9l3kxal5yh0k4bd4-systemd-252.5/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/BOOT/BOOTX64.EFI".
Random seed file /boot/loader/random-seed successfully written (32 bytes).
Traceback (most recent call last):
  File "/nix/store/x0mpg5c5q97xji3vx0x1vxvmidqac37s-systemd-boot", line 337, in <module>
    main()
  File "/nix/store/x0mpg5c5q97xji3vx0x1vxvmidqac37s-systemd-boot", line 289, in main
    mkdir_p("/boot/efi/nixos")
  File "/nix/store/x0mpg5c5q97xji3vx0x1vxvmidqac37s-systemd-boot", line 153, in mkdir_p
    os.makedirs(path)
  File "/nix/store/0n4y44dnaxafqs7cg625aldrb152x7bx-python3-3.10.10/lib/python3.10/os.py", line 225, in makedirs
    mkdir(name, mode)
FileNotFoundError: [Errno 2] No such file or directory: '/boot/efi/nixos'
warning: error(s) occurred while switching to the new configuration

```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Mount boot with `iocharset=utf8`
```
sudo umount /boot
sudo mount -o iocharset=utf8 /dev/sda1 /boot
```
2. Run `nixos-rebuild switch --install-bootloader`

### Expected behavior
/boot should be able to have `utf8` charset

### Screenshots
-

### Additional context
In `configuration.nix`
```
boot.loader.efi.efiSysMountPoint="/boot";
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 * nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/a2mfyh90szmc055ivfnv182b5a4naq90-nix-info
copying path '/nix/store/a2mfyh90szmc055ivfnv182b5a4naq90-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.0-rc3, NixOS, 23.05 (Stoat), 23.05.20230318.1603d11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(a): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222116
