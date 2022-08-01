From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pgcli: fix dependencies, add me as maintainer
Date: Mon, 01 Aug 2022 09:39:54 +0000
Message-ID: <184533.patch.d3057ead97bf@nixpkgs.nixlore.dev>
In-Reply-To: <184533@nixpkgs.nixlore.dev>
References: <184533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184533/commits/d3057ead97bfa277057006af284950a37aebb123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgcli/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pgcli/default.nix b/pkgs/development/python-modules/pgcli/default.nix
index 70e52493315e..bb369ffdc9d2 100644
--- a/pkgs/development/python-modules/pgcli/default.nix
+++ b/pkgs/development/python-modules/pgcli/default.nix
@@ -1,7 +1,6 @@
 { lib, stdenv
 , buildPythonPackage
 , fetchPypi
-, isPy3k
 , cli-helpers
 , click
 , configobj
@@ -29,6 +28,11 @@ buildPythonPackage rec {
     sha256 = "sha256-8DkwGH4n1g32WMqKBPtgHsXXR2xzXysVQsat7Fysj+I=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "pgspecial>=1.13.1,<2.0.0" "pgspecial>=1.13.1"
+  '';
+
   propagatedBuildInputs = [
     cli-helpers
     click
@@ -57,6 +61,6 @@ buildPythonPackage rec {
     homepage = "https://pgcli.com";
     changelog = "https://github.com/dbcli/pgcli/raw/v${version}/changelog.rst";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ dywedir ];
+    maintainers = with maintainers; [ dywedir SuperSandro2000 ];
   };
 }
