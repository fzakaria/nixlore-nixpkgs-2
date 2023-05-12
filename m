From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 253.3 -> 253.5
Date: Fri, 12 May 2023 08:59:31 +0000
Message-ID: <229610.r1424075989@nixpkgs.nixlore.dev>
In-Reply-To: <229610@nixpkgs.nixlore.dev>
References: <229610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229610#pullrequestreview-1424075989
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this working for you when doing `nixos-rebuild switch` on a machine that uses systemd-boot instead of grub? I see:
```
building Nix...
building the system configuration...
Traceback (most recent call last):
  File "/nix/store/mjr87jaq5hhz5ryb9f7z0za27lswjcd8-systemd-boot", line 341, in <module>
    main()
  File "/nix/store/mjr87jaq5hhz5ryb9f7z0za27lswjcd8-systemd-boot", line 271, in main
    raise Exception("could not find any previously installed systemd-boot")
Exception: could not find any previously installed systemd-boot
warning: error(s) occurred while switching to the new configuration
```
Comparing
`/nix/store/mhpnqr23kzp3y5bv2xiwa67vcw7xvnpb-systemd-253.3/bin/bootctl --esp-path=/boot status` and
`/nix/store/diyj1r8v3gyx2cbgs8kshfqvp0yfmqiw-systemd-253.4/bin/bootctl --esp-path=/boot status`, I see
```
# diff -u old new
--- old 2023-05-12 08:55:24.060837630 +0000
+++ new 2023-05-12 08:54:53.190717241 +0000
@@ -28,8 +28,8 @@

 Available Boot Loaders on ESP:
           ESP: /boot (/dev/disk/by-partuuid/d916e420-89fd-42f0-8810-496fe3167634)
-         File: ├─/EFI/systemd/systemd-bootx64.efi (systemd-boot 253.3)
-               └─/EFI/BOOT/BOOTX64.EFI (systemd-boot 253.3)
+         File: ├─/EFI/systemd/systemd-bootx64.efi
+               └─/EFI/BOOT/BOOTX64.EFI

 Boot Loaders Listed in EFI Variables:
         Title: Linux Boot Manager
```
<hr>

(and FWIW, systemd 253.4 systemd-boot does install and boot fine if I edit systemd-boot-builder to do `subprocess.check_call(["@systemd@/bin/bootctl", "--esp-path=@efiSysMountPoint@", "--graceful"] + bootctl_flags + ["update"])` without checking any versions beforehand.)
