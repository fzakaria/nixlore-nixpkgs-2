From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.CNAnorm: fix fortran compile error
Date: Sun, 13 Dec 2026 13:33:01 +0000
Message-ID: <601858.patch.e2c0edce6ff0@nixpkgs.nixlore.dev>
In-Reply-To: <601858@nixpkgs.nixlore.dev>
References: <601858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601858/commits/e2c0edce6ff06e259561e2c4c21e47582ed331e3
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a883678caaf2..48ca87c13816 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2336,6 +2336,15 @@ let
       };
     });
 
+    CNAnorm = old.CNAnorm.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        R_MAKEVARS_SITE = pkgs.writeText "Makevars" ''
+            FFLAGS = -g -O2 -std=f95
+            FCFLAGS = -g -O2 -std=f95
+          '';
+      };
+    });
+
     ChIPXpress = old.ChIPXpress.override { hydraPlatforms = [ ]; };
 
     ChemmineOB = old.ChemmineOB.overrideAttrs (attrs: {
