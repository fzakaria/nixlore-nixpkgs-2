From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.hsc3-mode: use trivialBuild
Date: Wed, 24 May 2023 14:41:01 +0000
Message-ID: <233831.patch.3ac96ee2224a@nixpkgs.nixlore.dev>
In-Reply-To: <233831@nixpkgs.nixlore.dev>
References: <233831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233831/commits/3ac96ee2224a96afb9e1b7b307cd683b75c7c5f7
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/hsc3/default.nix          | 21 +++++++------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3/default.nix
index 3b20326d96f5..86b9e274a967 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3/default.nix
@@ -1,24 +1,17 @@
-{ lib, stdenv, fetchurl, emacs }:
+{ lib, trivialBuild, fetchurl, haskell-mode }:
 
-# this package installs the emacs-mode which
-# resides in the hsc3 sources.
-
-let version = "0.15";
-
-in stdenv.mkDerivation {
+trivialBuild rec {
   pname = "hsc3-mode";
-  inherit version;
+  version = "0.15";
+
   src = fetchurl {
-    url = "mirror://hackage/hsc3-0.15/hsc3-0.15.tar.gz";
+    url = "mirror://hackage/hsc3-${version}/hsc3-${version}.tar.gz";
     sha256 = "2f3b15655419cf8ebe25ab1c6ec22993b2589b4ffca7c3a75ce478ca78a0bde6";
   };
 
-  buildInputs = [ emacs ];
+  packageRequires = [ haskell-mode ];
 
-  installPhase = ''
-    mkdir -p "$out/share/emacs/site-lisp"
-    cp "emacs/hsc3.el" "$out/share/emacs/site-lisp"
-  '';
+  sourceRoot = "hsc3-${version}/emacs";
 
   meta = {
     homepage = "http://rd.slavepianos.org/?t=hsc3";
