From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powershell: Add keyutils
Date: Thu, 08 Jul 2021 10:14:23 +0000
Message-ID: <129631.patch.72780d8179dc@nixpkgs.nixlore.dev>
In-Reply-To: <129631@nixpkgs.nixlore.dev>
References: <129631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129631/commits/72780d8179dc150fb3d443ac5d88ee6df11b31b5
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/powershell/default.nix | 50 ++++++++++++++++++++----------
 1 file changed, 33 insertions(+), 17 deletions(-)

diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
index 135cfb40ff0a..562d457c382d 100644
--- a/pkgs/shells/powershell/default.nix
+++ b/pkgs/shells/powershell/default.nix
@@ -1,21 +1,37 @@
-{ stdenv, lib, autoPatchelfHook, fetchzip, libunwind, libuuid, icu, curl
-, darwin, makeWrapper, less, openssl_1_1, pam, lttng-ust }:
+{ stdenv
+, lib
+, autoPatchelfHook
+, fetchzip
+, libunwind
+, libuuid
+, icu
+, curl
+, darwin
+, makeWrapper
+, less
+, openssl_1_1
+, pam
+, lttng-ust
+, keyutils
+}:
 
-let archString = if stdenv.isAarch64 then "arm64"
-                 else if stdenv.isx86_64 then "x64"
-                 else throw "unsupported platform";
-    platformString = if stdenv.isDarwin then "osx"
-                     else if stdenv.isLinux then "linux"
-                     else throw "unsupported platform";
-    platformSha = if stdenv.isDarwin then "0w44ws8b6zfixf7xz93hmplqsx18279n9x8j77y4rbzs13fldvsn"
-                     else if (stdenv.isLinux && stdenv.isx86_64) then "0xm7l49zhkz2fly3d751kjd5cy3ws9zji9i0061lkd06dvkch7jy"
-                     else if (stdenv.isLinux && stdenv.isAarch64) then "1axbi4kmb1ydys7c45jhp729w1srid3c8jgivb4bdmdp56rf6h32"
-                     else throw "unsupported platform";
-    platformLdLibraryPath = if stdenv.isDarwin then "DYLD_FALLBACK_LIBRARY_PATH"
-                     else if stdenv.isLinux then "LD_LIBRARY_PATH"
-                     else throw "unsupported platform";
-                     libraries = [ libunwind libuuid icu curl openssl_1_1 ] ++
-                       (if stdenv.isLinux then [ pam lttng-ust ] else [ darwin.Libsystem ]);
+let
+  archString = if stdenv.isAarch64 then "arm64"
+    else if stdenv.isx86_64 then "x64"
+    else throw "unsupported platform";
+  platformString = if stdenv.isDarwin then "osx"
+    else if stdenv.isLinux then "linux"
+    else throw "unsupported platform";
+  platformSha = if stdenv.isDarwin then "0w44ws8b6zfixf7xz93hmplqsx18279n9x8j77y4rbzs13fldvsn"
+    else if (stdenv.isLinux && stdenv.isx86_64) then "0xm7l49zhkz2fly3d751kjd5cy3ws9zji9i0061lkd06dvkch7jy"
+    else if (stdenv.isLinux && stdenv.isAarch64) then "1axbi4kmb1ydys7c45jhp729w1srid3c8jgivb4bdmdp56rf6h32"
+    else throw "unsupported platform";
+  platformLdLibraryPath = if stdenv.isDarwin then "DYLD_FALLBACK_LIBRARY_PATH"
+    else if stdenv.isLinux then "LD_LIBRARY_PATH"
+    else throw "unsupported platform";
+  libraries = [ libunwind libuuid icu curl openssl_1_1 ]
+    ++ lib.optionals stdenv.isLinux [ pam lttng-ust keyutils ]
+    ++ lib.optionals stdenv.isDarwin [ darwin.Libsystem ];
 in
 stdenv.mkDerivation rec {
   pname = "powershell";
