From: "daniel" <d.kahlenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: guard desktop file removal
Date: Mon, 15 Feb 2021 10:55:52 +0000
Message-ID: <113189.patch.e74ae54da586@nixpkgs.nixlore.dev>
In-Reply-To: <113189@nixpkgs.nixlore.dev>
References: <113189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113189/commits/e74ae54da58655d9a348e4324dcffaa7d831dbe3
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The qemu.desktop file should only be attempted to be removed if available.
---
 pkgs/applications/virtualization/qemu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index d83c6d350e2e..8f6b1ed9a922 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -143,7 +143,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     # the .desktop is both invalid and pointless
-    rm -f $out/share/applications/qemu.desktop
+    test -e $out/share/applications/qemu.desktop && rm -f $out/share/applications/qemu.desktop
 
     # copy qemu-ga (guest agent) to separate output
     mkdir -p $ga/bin
