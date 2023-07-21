From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.reticulate: allow a python to be specified
Date: Fri, 21 Jul 2023 04:06:00 +0000
Message-ID: <244612.patch.cd55dd727e31@nixpkgs.nixlore.dev>
In-Reply-To: <244612@nixpkgs.nixlore.dev>
References: <244612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244612/commits/cd55dd727e319d591671fcee5d74f0c039c3f38c
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ad76b9750410..c87cdcacae76 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1321,6 +1321,16 @@ let
       RGL_USE_NULL = "true";
     });
 
+    reticulate = old.reticulate.overrideAttrs (_: {
+      preConfigure = ''
+        if [ ! -z ''${python+x} ] ; then
+          substituteInPlace R/zzz.R --replace \
+            ".onLoad <- function(libname, pkgname) {" \
+            ".onLoad <- function(libname, pkgname) { Sys.setenv(RETICULATE_PYTHON='$python/bin/python');"
+        fi
+      '';
+    });
+
     Rhdf5lib = let
       hdf5 = pkgs.hdf5_1_10.overrideAttrs (attrs: {configureFlags = attrs.configureFlags ++ ["--enable-cxx"];});
     in old.Rhdf5lib.overrideAttrs (attrs: {
