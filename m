From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] krename: add patches to build with podofo 0.10
Date: Sat, 03 Jun 2023 18:48:57 +0000
Message-ID: <235811.patch.7c78b1a107a1@nixpkgs.nixlore.dev>
In-Reply-To: <235811@nixpkgs.nixlore.dev>
References: <235811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235811/commits/7c78b1a107a1ab5cca62f169adb7bba17ed764fc
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/krename/default.nix | 33 ++++++++++++++++++----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/krename/default.nix b/pkgs/applications/misc/krename/default.nix
index 7972f78834da..6dd701c5e795 100644
--- a/pkgs/applications/misc/krename/default.nix
+++ b/pkgs/applications/misc/krename/default.nix
@@ -1,8 +1,17 @@
-{
-  mkDerivation, fetchurl, lib,
-  extra-cmake-modules, kdoctools, wrapGAppsHook,
-  kconfig, kinit, kjsembed, taglib, exiv2, podofo,
-  kcrash
+{ mkDerivation
+, fetchurl
+, fetchpatch
+, lib
+, extra-cmake-modules
+, kdoctools
+, wrapGAppsHook
+, kconfig
+, kinit
+, kjsembed
+, taglib
+, exiv2
+, podofo
+, kcrash
 }:
 
 let
@@ -17,6 +26,20 @@ in mkDerivation rec {
     sha256 = "sha256-sjxgp93Z9ttN1/VaxV/MqKVY+miq+PpcuJ4er2kvI+0=";
   };
 
+  patches = [
+    # https://invent.kde.org/utilities/krename/-/merge_requests/20
+    (fetchpatch {
+      name = "podofo-0.10-compat.part-1.patch";
+      url = "https://invent.kde.org/utilities/krename/-/commit/c0fa9edaad597271ffc34da1f45fa539e3ff5ef5.patch";
+      sha256 = "sha256-4kNCUnw3AUK/wfkYRdAnmIWaeZeSag/+1XMjpzWuDaY=";
+    })
+    (fetchpatch {
+      name = "podofo-0.10-compat.part-2.patch";
+      url = "https://invent.kde.org/utilities/krename/-/commit/0eb28403821a79d8aa3ac346067ad6ebb2fe06c1.patch";
+      sha256 = "sha256-9r9NKqM0cH0EFLbaE3WW4SfjI49n5wxY309HQ07Nuoo=";
+    })
+  ];
+
   buildInputs = [ taglib exiv2 podofo ];
 
   nativeBuildInputs = [ extra-cmake-modules kdoctools wrapGAppsHook ];
