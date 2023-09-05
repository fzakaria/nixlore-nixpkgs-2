From: "williamdemeo" <williamdemeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild failed with systemd-boot
Date: Tue, 05 Sep 2023 21:25:41 +0000
Message-ID: <151177.c1707330002@nixpkgs.nixlore.dev>
In-Reply-To: <151177@nixpkgs.nixlore.dev>
References: <151177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151177#issuecomment-1707330002
X-GitHub-Login: williamdemeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue when doing `sudo nixos-rebuild switch`.

I get

`FileNotFoundError: [Errno 2] No such file or directory: '/nix/var/nix/profiles/system-3-link/kernel'`

Here's the output of `nix-shell -p nix-info --run "nix-info -m"`
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.19, NixOS, 23.05 (Stoat), 23.05pre464727.ac718d02867`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos, nixpkgs, unstable"`
 - channels(williamdemeo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Here's the tail of the output of `sudo nixos-rebuild switch`:
```
building '/nix/store/pyz40fyg37fgyh5vik2346z6k0blmjag-nixos-system-alonzo-23.11pre521611.e56990880811.drv'...
updating systemd-boot from 252.5 to 253.6
Copied "/nix/store/3i9bs65cm7zwl5664yyngxbgla7s54ga-systemd-253.6/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/efi/EFI/systemd/systemd-bootx64.efi".
Copied "/nix/store/3i9bs65cm7zwl5664yyngxbgla7s54ga-systemd-253.6/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/efi/EFI/BOOT/BOOTX64.EFI".
Traceback (most recent call last):
  File "/nix/store/38bfdh3anlicm8qr8damgvz9k0g5ghmn-systemd-boot", line 341, in <module>
    main()
  File "/nix/store/38bfdh3anlicm8qr8damgvz9k0g5ghmn-systemd-boot", line 310, in main
    raise e
  File "/nix/store/38bfdh3anlicm8qr8damgvz9k0g5ghmn-systemd-boot", line 299, in main
    write_entry(*gen, machine_id, current=is_default)
  File "/nix/store/38bfdh3anlicm8qr8damgvz9k0g5ghmn-systemd-boot", line 111, in write_entry
    kernel = copy_from_profile(profile, generation, specialisation, "kernel")
  File "/nix/store/38bfdh3anlicm8qr8damgvz9k0g5ghmn-systemd-boot", line 84, in copy_from_profile
    copy_if_not_exists(store_file_path, "/boot/efi%s" % (efi_file_path))
  File "/nix/store/38bfdh3anlicm8qr8damgvz9k0g5ghmn-systemd-boot", line 29, in copy_if_not_exists
    shutil.copyfile(source, dest)
  File "/nix/store/pkj7cgmz66assy7l18zc7j992npb41nx-python3-3.10.12/lib/python3.10/shutil.py", line 254, in copyfile
    with open(src, 'rb') as fsrc:
FileNotFoundError: [Errno 2] No such file or directory: '/nix/var/nix/profiles/system-3-link/kernel'
warning: error(s) occurred while switching to the new configuration

~ took 22m10s 
```
