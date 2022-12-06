From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] androidenv: use emulator from the path that makes it find qemu
Date: Tue, 06 Dec 2022 20:23:37 +0000
Message-ID: <204849.patch.9c6db1c571d7@nixpkgs.nixlore.dev>
In-Reply-To: <204849@nixpkgs.nixlore.dev>
References: <204849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204849/commits/9c6db1c571d7fcf91877c91aff3088faf393607c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d0e691c9fee72b55fa4ecfe88e72cdd696e08100)
---
 .../mobile/androidenv/compose-android-packages.nix           | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index ed4cb4d527b1..bf5f937edcde 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -305,6 +305,11 @@ rec {
           ln -s $i $out/bin
       done
 
+      ${lib.optionalString includeEmulator ''
+        rm $out/bin/emulator
+        ln -s $out/libexec/android-sdk/emulator/emulator $out/bin
+      ''}
+
       # Write licenses
       mkdir -p licenses
       ${lib.concatMapStrings (licenseName:
