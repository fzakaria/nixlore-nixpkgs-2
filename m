From: "xyno" <me@phochkamp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] installation-cd: set grub timeout via boot.loader.timeout
Date: Fri, 15 Jul 2022 11:03:20 +0000
Message-ID: <181594.patch.4527fe3043e3@nixpkgs.nixlore.dev>
In-Reply-To: <181594@nixpkgs.nixlore.dev>
References: <181594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181594/commits/4527fe3043e3dd31047103825c546ec64abb5c7d
X-GitHub-Login: thexyno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index d1ccc6c2072f..cb1ebdd88970 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -281,7 +281,7 @@ let
     if serial; then set with_serial=yes ;fi
     export with_serial
     clear
-    set timeout=10
+    set timeout=${toString config.boot.loader.timeout}
 
     # This message will only be viewable when "gfxterm" is not used.
     echo ""
