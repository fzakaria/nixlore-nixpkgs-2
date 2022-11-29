From: "Alyssa Ross" <alyssa.ross@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "libguestfs: remove unnecessary ? null from inputs"
Date: Tue, 29 Nov 2022 13:11:26 +0000
Message-ID: <203594.patch.17e08e095ff6@nixpkgs.nixlore.dev>
In-Reply-To: <203594@nixpkgs.nixlore.dev>
References: <203594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203594/commits/17e08e095ff6a9a0ae41a04918329c19abf8fee4
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e3fb23dc8cf645ae47edbb34075da45be2212ab4.

"appliance" is not the name of a package that can be provided by
callPackage, but a parameter that has to be explicitly passed in.
It's therefore not correct to remove the default value for it — it
broke eval!
---
 pkgs/development/libraries/libguestfs/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
index bf8750ffdd0e..745b1a180008 100644
--- a/pkgs/development/libraries/libguestfs/default.nix
+++ b/pkgs/development/libraries/libguestfs/default.nix
@@ -35,12 +35,13 @@
 , perlPackages
 , ocamlPackages
 , libtirpc
-, withAppliance ? true
-, appliance
+, appliance ? null
 , javaSupport ? false
 , jdk
 }:
 
+assert appliance == null || lib.isDerivation appliance;
+
 stdenv.mkDerivation rec {
   pname = "libguestfs";
   version = "1.48.4";
@@ -127,13 +128,13 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  postFixup = lib.optionalString withAppliance ''
+  postFixup = lib.optionalString (appliance != null) ''
     mkdir -p $out/{lib,lib64}
     ln -s ${appliance} $out/lib64/guestfs
     ln -s ${appliance} $out/lib/guestfs
   '';
 
-  doInstallCheck = withAppliance;
+  doInstallCheck = appliance != null;
   installCheckPhase = ''
     runHook preInstallCheck
 
@@ -160,6 +161,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ offline ];
     platforms = platforms.linux;
     # this is to avoid "output size exceeded"
-    hydraPlatforms = if withAppliance then appliance.meta.hydraPlatforms else platforms.linux;
+    hydraPlatforms = if appliance != null then appliance.meta.hydraPlatforms else platforms.linux;
   };
 }
