From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/78] flutter: Use autoPatchelfHook for SDK artifacts
Date: Sun, 13 Nov 2022 13:25:36 +0000
Message-ID: <201027.patch.94a34aadf6d3@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/94a34aadf6d3f7a78cad181a555d4d162a7e7914
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows SDK artifacts (including build tools and libraries) to use the right interpreter and library locations, abolishing the need for a FHS or post-build patches.

`autoPatchelf` has been used through `autoPatchelfHook`, instead of the `autoPatchelf` command on just the artifact directory, due to the latter method not patching interpreter paths (https://discourse.nixos.org/t/trying-to-use-autopatchelf/24003).

Co-authored-by: FlafyDev <flafyarazi@gmail.com>
Co-authored-by: gilice <gilice@proton.me>
Co-authored-by: hacker1024 <hacker1024@users.sourceforge.net>
---
 pkgs/development/compilers/flutter/flutter.nix | 18 ++++++++++++++++--
 pkgs/development/compilers/flutter/wrapper.nix |  3 +--
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index de6f29306765..dd76600edb5f 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -4,12 +4,25 @@
 , src
 
 , lib
-, git
 , stdenv
+, autoPatchelfHook
+, git
 , which
+, atk
+, glib
+, gtk3
+, libepoxy
 }:
 
 let
+  # Libraries that Flutter artifacts depend on at runtime.
+  artifactRuntimeDeps = [
+    atk
+    glib
+    gtk3
+    libepoxy
+  ];
+
   self =
     stdenv.mkDerivation {
       name = "$flutter-${version}-unwrapped";
@@ -17,7 +30,8 @@ let
 
       outputs = [ "out" "cache" ];
 
-      buildInputs = [ git ];
+      nativeBuildInputs = [ autoPatchelfHook ];
+      buildInputs = [ git ] ++ artifactRuntimeDeps;
 
       postPatch = ''
         patchShebangs --build ./bin/
diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index 7b6fd464e35a..7d7747217ad0 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -95,6 +95,5 @@ in
     --prefix PATH : '${lib.makeBinPath buildTools}' \
     --prefix PKG_CONFIG_PATH : '${builtins.concatStringsSep ":" pkgConfigDirectories}' \
     --prefix CXXFLAGS "''\t" '${builtins.concatStringsSep " " cppFlags}' \
-    --prefix LDFLAGS "''\t" '${builtins.concatStringsSep " " (map (flag: "-Wl,${flag}") linkerFlags)}' \
-    --suffix LD_LIBRARY_PATH : '${lib.makeLibraryPath appPrebuiltDeps}'
+    --prefix LDFLAGS "''\t" '${builtins.concatStringsSep " " (map (flag: "-Wl,${flag}") linkerFlags)}'
 '')
