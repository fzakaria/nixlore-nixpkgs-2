From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] fix build inputs for vsketch
Date: Fri, 24 Jun 2022 23:39:33 +0000
Message-ID: <178901.patch.83113107803b@nixpkgs.nixlore.dev>
In-Reply-To: <178901@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901/commits/83113107803bdeea5f962dfc9b7ec6aaaf99f0e4
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/vsketch/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/vsketch/default.nix b/pkgs/applications/graphics/vsketch/default.nix
index a5de74a79dc4..f615a833d1e2 100644
--- a/pkgs/applications/graphics/vsketch/default.nix
+++ b/pkgs/applications/graphics/vsketch/default.nix
@@ -33,11 +33,9 @@ buildPythonPackage rec {
   format = "pyproject";
 
   nativeBuildInputs = [ qt5.wrapQtAppsHook ];
-  propagatedNativeBuildInputs = [
-    shapely numpy pyside2 qasync watchfiles
-  ];
   propagatedBuildInputs = [
-    vpype pnoise 
+    vpype pnoise qasync watchfiles
+    shapely numpy pyside2 
     colorama cookiecutter matplotlib multiprocess 
 
     poetry-core
