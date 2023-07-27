From: "Sergey Kazenyuk" <kazenyuk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] superTuxKart: fix build on darwin
Date: Thu, 27 Jul 2023 04:40:58 +0000
Message-ID: <245657.patch.4635eebb1c3e@nixpkgs.nixlore.dev>
In-Reply-To: <245657@nixpkgs.nixlore.dev>
References: <245657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245657/commits/4635eebb1c3e3cf3bdcf856581258efac531ab22
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/super-tux-kart/default.nix | 5 ++++-
 pkgs/top-level/all-packages.nix       | 2 +-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
index b20d00a8da4e..bd79b889f157 100644
--- a/pkgs/games/super-tux-kart/default.nix
+++ b/pkgs/games/super-tux-kart/default.nix
@@ -22,6 +22,7 @@
 , libopenglrecorder
 , sqlite
 , Cocoa
+, IOBluetooth
 , IOKit
 , libsamplerate
 , shaderc
@@ -111,7 +112,9 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optional (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isLinux) libopenglrecorder
   ++ lib.optional stdenv.hostPlatform.isLinux openal
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ OpenAL IOKit Cocoa libsamplerate ];
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    Cocoa IOBluetooth IOKit OpenAL libsamplerate
+  ];
 
   cmakeFlags = [
     "-DBUILD_RECORDER=${if (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isLinux) then "ON" else "OFF"}"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba142c1e461a..9a722da73cd4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37964,7 +37964,7 @@ with pkgs;
   superTux = callPackage ../games/supertux { };
 
   superTuxKart = callPackage ../games/super-tux-kart {
-    inherit (darwin.apple_sdk.frameworks) Cocoa IOKit OpenAL;
+    inherit (darwin.apple_sdk.frameworks) Cocoa IOBluetooth IOKit OpenAL;
   };
 
   synthv1 = libsForQt5.callPackage ../applications/audio/synthv1 { };
