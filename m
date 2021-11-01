From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd-boot fails to recognize keyboard input on some systems
Date: Mon, 01 Nov 2021 15:40:54 +0000
Message-ID: <143847.c956343067@nixpkgs.nixlore.dev>
In-Reply-To: <143847@nixpkgs.nixlore.dev>
References: <143847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143847#issuecomment-956343067
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working through verifying the suggested fixes. I've settled on the following patching method to rebuild less than the entire world. 
```diff
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 0f76d7d6b24..2d78ad0935f 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -14,7 +14,13 @@ let
 
     inherit (pkgs) python3;
 
-    systemd = config.systemd.package;
+#    systemd = config.systemd.package;
+#    systemd = (config.systemd.package.override {
+#      stdenv = pkgs.gcc11Stdenv;
+#    });
+    systemd = config.systemd.package.overrideAttrs (oldAttrs: {
+      patches = oldAttrs.patches ++ [ ./0024-PATCH-PARTIAL-REVERT-commit-tree-wide-replace-strver.patch ];
+    });
 
     nix = config.nix.package.out;

```
The arch partial revert patch may not actually work. They may have fixed it by building with gcc11. ~few days and I should be able to say which of the three possible options fix the bootloader for my system. Likely the slowest thing at this point would be figuring out what the back port patch for 19191 will be for the nix systemd-stable + patch set.
