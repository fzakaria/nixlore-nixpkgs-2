From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: wire up new memtest efi binary into bootloaders
Date: Tue, 03 Jan 2023 14:21:50 +0000
Message-ID: <199663.c1369824501@nixpkgs.nixlore.dev>
In-Reply-To: <199663@nixpkgs.nixlore.dev>
References: <199663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199663#issuecomment-1369824501
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to substitute the EFI variant on grub with `memtest86plus`.

```patch
diff --git a/nixos/modules/system/boot/loader/grub/memtest.nix b/nixos/modules/system/boot/loader/grub/memtest.nix
index ccb6e8cc3ca..7e1d47ea1fb 100644
--- a/nixos/modules/system/boot/loader/grub/memtest.nix
+++ b/nixos/modules/system/boot/loader/grub/memtest.nix
@@ -73,12 +73,12 @@ in
       ];
 
       boot.loader.grub.extraFiles = {
-        "memtest86.efi" = "${pkgs.memtest86-efi}/BOOTX64.efi";
+        "memtest.efi" = "${pkgs.memtest86plus}/memtest.efi";
       };
 
       boot.loader.grub.extraEntries = ''
-        menuentry "Memtest86" {
-          chainloader /memtest86.efi
+        menuentry "Memtest86+" {
+          linux /@bootRoot@/memtest.efi
         }
       '';
     })
```

This results in a boot entry like this:

```
menuentry "Memtest86+" {
  linux /($drive1)/gaia/boot/memtest.efi
}
```

The file is correctly copied to `/boot/memtest.efi`, but GRUB can't find it.

I use GRUB_CRYPTDISK and I don't have a dedicated boot partition. The `@bootRoot@` variable seems to point to my EFI Partition at `/boot/efi`, which means `@bootRoot@` is the wrong partition for my setup. Also since GRUB unlocks my root partition the original `/memtest86.efi` also wouldn't work, because it would need to look at `/boot/memtest86.efi` instead.

I don't think we correctly identify the location of `/boot`  within GRUB in all cases.

I can edit the path and replace  `drive1` with `drive2`, which makes the boot entry work.
