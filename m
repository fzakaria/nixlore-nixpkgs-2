From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icesl: 2.4.1 -> 2.5.3
Date: Sun, 13 Dec 2026 22:31:06 +0000
Message-ID: <602091.patch.03795fac0255@nixpkgs.nixlore.dev>
In-Reply-To: <602091@nixpkgs.nixlore.dev>
References: <602091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602091/commits/03795fac025561d3d5a5ce695e68e5f9828d0a3a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's download URLs now redirect; fetch 2.5.3 from the Internet Archive.
The binary needs the Lua 5.1 ABI, OpenSSL and libstdc++ (libgccjit lacks it).
Keep the bundled libluabind.so; nixpkgs luabind is static-only.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ic/icesl/package.nix | 37 +++++++++++++++++--------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ic/icesl/package.nix b/pkgs/by-name/ic/icesl/package.nix
index 9fa59b944257..aba77007df94 100644
--- a/pkgs/by-name/ic/icesl/package.nix
+++ b/pkgs/by-name/ic/icesl/package.nix
@@ -12,15 +12,14 @@
   libsm,
   libxext,
   glibc,
-  lua5_2_compat,
-  luabind,
+  lua5_1,
+  openssl,
   glfw,
-  libgccjit,
   dialog,
   makeWrapper,
 }:
 let
-  lua = lua5_2_compat;
+  lua = lua5_1;
   lpath = lib.makeLibraryPath [
     libxmu
     libxi
@@ -34,26 +33,27 @@ let
     glibc
     lua
     glfw
-    luabind
-    libgccjit
+    openssl
+    stdenv.cc.cc.lib
   ];
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "iceSL";
-  version = "2.4.1";
+  version = "2.5.3";
+
+  # icesl.loria.fr now redirects to icesl/icesl-builds, which only carries amd64
+  # beta snapshots, so the 2.5.3 release is fetched from the Internet Archive.
 
   src =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchzip {
-        url = "https://icesl.loria.fr/assets/other/download.php?build=${version}&os=amd64";
-        extension = "zip";
-        sha256 = "0rrnkqkhlsjclif5cjbf17qz64vs95ja49xarxjvq54wb4jhbs4l";
+        url = "https://web.archive.org/web/20261006202836id_/https://icesl.loria.fr/assets/packages/linux/amd64/IceSL_amd64.zip";
+        sha256 = "1rbg2gxf6p08d3jkfrnjm9mzfq4babcl52mcbp6df5lnqj54gg7l";
       }
     else if stdenv.hostPlatform.system == "i686-linux" then
       fetchzip {
-        url = "https://icesl.loria.fr/assets/other/download.php?build=${version}&os=i386";
-        extension = "zip";
-        sha256 = "0n2yyxzw0arkc70f0qli4n5chdlh9vc7aqizk4v7825mcglhwlyh";
+        url = "https://web.archive.org/web/20261006202836id_/https://icesl.loria.fr/assets/packages/linux/i386/IceSL_i386.zip";
+        sha256 = "01znrqalb9iwajly4iww99by5j56w21dk9pxk7ah8fzghlyn0kcz";
       }
     else
       throw "Unsupported architecture";
@@ -61,15 +61,18 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
   installPhase = ''
     cp -r ./ $out
-    rm $out/bin/*.so
-    mkdir $out/oldbin
+    rm $out/bin/liblua.so
+    # nixpkgs luabind only provides a static library
+    mkdir $out/oldbin $out/lib
+    mv $out/bin/libluabind.so $out/lib/libluabind.so
     mv $out/bin/IceSL-slicer $out/oldbin/IceSL-slicer
     runHook postInstall
   '';
 
   postInstall = ''
+    patchelf --set-rpath "${lpath}" $out/lib/libluabind.so
     patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath "${lpath}" \
+      --set-rpath "$out/lib:${lpath}" \
       $out/oldbin/IceSL-slicer
     makeWrapper $out/oldbin/IceSL-slicer $out/bin/icesl --prefix PATH : ${dialog}/bin
   '';
