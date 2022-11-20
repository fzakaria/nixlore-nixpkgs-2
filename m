From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] androidenv: add comment explaining why the link change is required
Date: Sun, 20 Nov 2022 20:28:02 +0000
Message-ID: <202088.patch.3799540f9f1a@nixpkgs.nixlore.dev>
In-Reply-To: <202088@nixpkgs.nixlore.dev>
References: <202088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202088/commits/3799540f9f1aa71daf72cb326dd161194a21982f
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/compose-android-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index 6b5752258bb8..e379c12f9716 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -312,6 +312,7 @@ rec {
           ln -s $i $out/bin
       done
 
+      # the emulator auto-linked from platform-tools does not find its local qemu, while this one does
       ${lib.optionalString includeEmulator ''
         rm $out/bin/emulator
         ln -s $out/libexec/android-sdk/emulator/emulator $out/bin
