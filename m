From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] pgadmin: revert version string
Date: Tue, 19 Apr 2022 22:54:22 +0000
Message-ID: <169370.patch.0dd6926b29a4@nixpkgs.nixlore.dev>
In-Reply-To: <169370@nixpkgs.nixlore.dev>
References: <169370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169370/commits/0dd6926b29a4510d5e1d7540dd5d6a0fb485e578
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/tools/admin/pgadmin/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
index 8b40687ec0b3..ac3af0c1edf9 100644
--- a/pkgs/tools/admin/pgadmin/default.nix
+++ b/pkgs/tools/admin/pgadmin/default.nix
@@ -11,9 +11,7 @@
 let
 
   pname = "pgadmin";
-  majorVersion = "6";
-  minorVersion = "8";
-  version = "${majorVersion}.${minorVersion}";
+  version = "6.8";
 
   src = fetchurl {
     url = "https://ftp.postgresql.org/pub/pgadmin/pgadmin4/v${version}/source/pgadmin4-${version}.tar.gz";
@@ -84,7 +82,7 @@ let
       ];
     });
     flask-paranoid = prev.flask-paranoid.overridePythonAttrs (oldAttrs: rec {
-      # Nothing of interest changed from 0.2 to 0.3
+      # tests fail due to downgrades here
       doCheck = false;
     });
     werkzeug = prev.werkzeug.overridePythonAttrs (oldAttrs: rec {
@@ -185,7 +183,7 @@ pythonPackages.buildPythonApplication rec {
 
   # speaklater3 is seperate because when passing buildDeps
   # to the test, it fails there due to a collision with speaklater
-  propagatedBuildInputs = buildDeps ++ [pythonPackages.speaklater3];
+  propagatedBuildInputs = buildDeps ++ [ pythonPackages.speaklater3 ];
 
   passthru.tests = {
     standalone = nixosTests.pgadmin4-standalone;
@@ -197,7 +195,7 @@ pythonPackages.buildPythonApplication rec {
     description = "Administration and development platform for PostgreSQL";
     homepage = "https://www.pgadmin.org/";
     license = licenses.mit;
-    changelog = "https://www.pgadmin.org/docs/pgadmin4/latest/release_notes_${majorVersion}_${minorVersion}.html";
+    changelog = "https://www.pgadmin.org/docs/pgadmin4/latest/release_notes_${lib.versions.major}_${versions.minor}.html";
     maintainers = with maintainers; [ gador ];
   };
 }
