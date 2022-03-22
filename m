From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: fix isoImage.grubTheme = null; logic
Date: Tue, 22 Mar 2022 04:22:32 +0000
Message-ID: <156754.c1074710768@nixpkgs.nixlore.dev>
In-Reply-To: <156754@nixpkgs.nixlore.dev>
References: <156754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156754#issuecomment-1074710768
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, squashfs takes awhile... But this works
You were just missing a pair of parens. Or this works (and is more consistent with the rest of the file):

```diff
diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -317,13 +317,13 @@ let
       set textmode=true
       terminal_output gfxterm console
     }
-    '' + lib.optionalString (config.isoImage.grubTheme != null) ''
+    ${lib.optionalString (config.isoImage.grubTheme != null) ''
     hiddenentry 'GUI mode' --hotkey 'g' {
       $(find ${config.isoImage.grubTheme} -iname '*.pf2' -printf "loadfont (\$root)/EFI/boot/grub-theme/%P\n")
       set textmode=false
       terminal_output gfxterm
     }
-    '' + ''
+    ''}
 
     # If the parameter iso_path is set, append the findiso parameter to the kernel
     # line. We need this to allow the nixos iso to be booted from grub directly.
```
