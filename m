From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] serenity: remove references to rootfs from libraries
Date: Sat, 13 Aug 2022 19:36:53 +0000
Message-ID: <186484.patch.f1524d777f2d@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484/commits/f1524d777f2d1483aa9e4925bf7fca678711e690
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/serenity/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/serenity/default.nix b/pkgs/os-specific/serenity/default.nix
index 949b170d9c18..15ca4457ce90 100644
--- a/pkgs/os-specific/serenity/default.nix
+++ b/pkgs/os-specific/serenity/default.nix
@@ -5,7 +5,7 @@
 , callPackage
 , buildPackages
 , pkgsBuildBuild
-, patchelf
+, removeReferencesTo
 }:
 let
   rev = "0bbd9040efbe97850a18a49a9cea25498d727f13";
@@ -39,10 +39,15 @@ let
     stdenvNoCC.mkDerivation {
       inherit pname version;
 
-      # FIXME: rpath is not rewritten to use dependency derivations
+      dontUnpack = true;
+
       buildInputs = builtins.attrValues deps;
 
-      dontUnpack = true;
+      nativeBuildInputs = [
+        removeReferencesTo
+        pkgsBuildBuild.autoPatchelfHook
+      ];
+
       installPhase = ''
         mkdir -p $out/lib $out/include
         find ${rootfs}/lib \
@@ -55,6 +60,10 @@ let
         fi
       '';
 
+      preFixup = ''
+        find $out/lib -type f -exec remove-references-to -t ${rootfs} {} +
+      '';
+
       meta = with lib; {
         description = "${pname}. A library for SerenityOS";
         homepage = "https://serenityos.org";
