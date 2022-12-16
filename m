From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] androidenv: use emulator from the path that makes it find qemu (#202088)
Date: Fri, 16 Dec 2022 15:03:37 +0000
Message-ID: <206418.patch.c75eeb5e94dc@nixpkgs.nixlore.dev>
In-Reply-To: <206418@nixpkgs.nixlore.dev>
References: <206418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206418/commits/c75eeb5e94dc824352b1a80269dc43f70b56bb0c
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ad25aa109830df7e8a0237e33638cdccf3cc9daa)
---
 .../mobile/androidenv/compose-android-packages.nix          | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index 217922886df8..e379c12f9716 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -312,6 +312,12 @@ rec {
           ln -s $i $out/bin
       done
 
+      # the emulator auto-linked from platform-tools does not find its local qemu, while this one does
+      ${lib.optionalString includeEmulator ''
+        rm $out/bin/emulator
+        ln -s $out/libexec/android-sdk/emulator/emulator $out/bin
+      ''}
+
       # Write licenses
       mkdir -p licenses
       ${lib.concatMapStrings (licenseName:
