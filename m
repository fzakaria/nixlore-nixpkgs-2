From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] rPackages.rrd: fix build
Date: Sat, 06 Nov 2021 00:24:38 +0000
Message-ID: <144820.patch.71723e1f6862@nixpkgs.nixlore.dev>
In-Reply-To: <144820@nixpkgs.nixlore.dev>
References: <144820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144820/commits/71723e1f68625f95a8a9cbabd8f66b02a77190c1
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 98f0ef3218b1..fc08ccd86548 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -449,6 +449,7 @@ let
     QF = [ pkgs.gsl ];
     PICS = [ pkgs.gsl ];
     RcppCWB = [ pkgs.pkg-config ];
+    rrd = [ pkgs.pkg-config ];
   };
 
   packagesWithBuildInputs = {
@@ -592,6 +593,7 @@ let
     scModels = [ pkgs.mpfr.dev ];
     multibridge = [ pkgs.mpfr.dev ];
     RcppCWB = with pkgs; [ pcre.dev glib.dev ];
+    rrd = [ pkgs.rrdtool ];
   };
 
   packagesRequiringX = [
@@ -1218,6 +1220,12 @@ let
           --replace "-lsqlite3" "-L${lib.makeLibraryPath [ pkgs.sqlite ]} -lsqlite3"
       '';
     });
+
+    rrd = old.rrd.overrideDerivation (attrs: {
+      preConfigure = ''
+        patchShebangs configure
+      '';
+    });
   };
 in
   self
