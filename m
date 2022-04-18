From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _7zz: build with useUasm in more platforms
Date: Mon, 18 Apr 2022 17:22:44 +0000
Message-ID: <169219.patch.8d81114a3768@nixpkgs.nixlore.dev>
In-Reply-To: <169219@nixpkgs.nixlore.dev>
References: <169219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169219/commits/8d81114a3768284574cbb4d2828dacfd9bde7d6b
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/7zz/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
index c4ccae0272eb..144a1b275926 100644
--- a/pkgs/tools/archivers/7zz/default.nix
+++ b/pkgs/tools/archivers/7zz/default.nix
@@ -3,7 +3,7 @@
 , fetchurl
 
 , uasm
-, useUasm ? stdenv.isx86_64
+, useUasm ? stdenv.isLinux
 
   # RAR code is under non-free unRAR license
   # see the meta.license section below for more details
@@ -13,11 +13,12 @@
 let
   inherit (stdenv.hostPlatform) system;
   platformSuffix =
-    if useUasm then
-      {
-        x86_64-linux = "_x64";
-      }.${system} or (throw "`useUasm` is not supported for system ${system}")
-    else "";
+    lib.optionalString useUasm {
+      aarch64-linux = "_arm64";
+      i686-linux = "_x86";
+      x86_64-linux = "_x64";
+    }.${system} or
+      (builtins.trace "7zz's ASM optimizations not available for `${system}`. Building without optimizations." "");
 in
 stdenv.mkDerivation rec {
   pname = "7zz";
