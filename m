From: "ash lea" <example@thisismyactual.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] gstreamer: fix build for musl
Date: Mon, 11 Sep 2023 23:41:36 +0000
Message-ID: <254641.patch.d626b03fe116@nixpkgs.nixlore.dev>
In-Reply-To: <254641@nixpkgs.nixlore.dev>
References: <254641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254641/commits/d626b03fe1168ef7880d0d6aca93e7127aa0be34
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/core/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
index ed7396f291cc..a805e0176b31 100644
--- a/pkgs/development/libraries/gstreamer/core/default.nix
+++ b/pkgs/development/libraries/gstreamer/core/default.nix
@@ -10,7 +10,6 @@
 , glib
 , makeWrapper
 , libcap
-, libunwind
 , elfutils # for libdw
 , bash-completion
 , lib
@@ -20,6 +19,9 @@
 , testers
 # Checks meson.is_cross_build(), so even canExecute isn't enough.
 , enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform, hotdoc
+# darwin.libunwind doesn't have pkg-config definitions so meson doesn't detect it.
+# also, libunwind doesn't work on musl
+, enableLibunwind ? stdenv.isLinux && !stdenv.hostPlatform.isMusl, libunwind
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -66,11 +68,12 @@ stdenv.mkDerivation (finalAttrs: {
     bash-completion
   ] ++ lib.optionals stdenv.isLinux [
     libcap
-    libunwind
     elfutils
   ] ++ lib.optionals stdenv.isDarwin [
     Cocoa
     CoreServices
+  ] ++ lib.optionals enableLibunwind [
+    libunwind
   ];
 
   propagatedBuildInputs = [
@@ -81,9 +84,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-Ddbghelp=disabled" # not needed as we already provide libunwind and libdw, and dbghelp is a fallback to those
     "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
     (lib.mesonEnable "doc" enableDocumentation)
+    (lib.mesonEnable "libunwind" enableLibunwind)
   ] ++ lib.optionals stdenv.isDarwin [
-    # darwin.libunwind doesn't have pkg-config definitions so meson doesn't detect it.
-    "-Dlibunwind=disabled"
     "-Dlibdw=disabled"
   ];
 
