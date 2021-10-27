From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild wrongly(?) thinks systemd-boot is "not installed in ESP"
Date: Wed, 27 Oct 2021 05:34:25 +0000
Message-ID: <93454.c952553174@nixpkgs.nixlore.dev>
In-Reply-To: <93454@nixpkgs.nixlore.dev>
References: <93454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93454#issuecomment-952553174
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing now the same issue. The suggested help, first running `bootctl install` and then running `nixos-rebuild boot --upgrade` did not help:

```
[root@vpn:/]# nixos-rebuild boot --upgrade
unpacking channels...
building Nix...
building the system configuration...
could not find any previously installed systemd-boot

[root@vpn:/]# bootctl install
Copied "/nix/store/088hbl3p0zs7xy8045s992wklffc6p1n-systemd-249.4/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/systemd/systemd-bootx64.efi".
Copied "/nix/store/088hbl3p0zs7xy8045s992wklffc6p1n-systemd-249.4/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/BOOT/BOOTX64.EFI".
Created "/boot/072a07c3d56e444e9f17e0548c28a2df".
Random seed file /boot/loader/random-seed successfully written (512 bytes).
Created EFI boot entry "Linux Boot Manager".

[root@vpn:/]# nixos-rebuild boot --upgrade
unpacking channels...
building Nix...
building the system configuration...
could not find any previously installed systemd-boot
```

Here's the content of `/boot/EFI/systemd`

```[root@vpn:/boot/EFI/systemd]# ls -al
total 112
drwxr-xr-x 2 root root  8192 Oct 27 07:29 .
drwxr-xr-x 6 root root  8192 Jul 29  2020 ..
-rwxr-xr-x 1 root root 95492 Jan  1  1980 systemd-bootx64.efi
```

Sysinfo:

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre325509.113fcf34abd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
