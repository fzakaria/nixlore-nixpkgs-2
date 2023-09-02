From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.logilab-constraint: add missing build dependencies
Date: Sat, 02 Sep 2023 02:28:45 +0000
Message-ID: <252873.patch.cfd8b8fe1dd8@nixpkgs.nixlore.dev>
In-Reply-To: <252873@nixpkgs.nixlore.dev>
References: <252873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252873/commits/cfd8b8fe1dd8f8732a6e746327b59c6e862d0150
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/logilab/constraint.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/logilab/constraint.nix b/pkgs/development/python-modules/logilab/constraint.nix
index e609558d4c927..de8ad4fd0226d 100644
--- a/pkgs/development/python-modules/logilab/constraint.nix
+++ b/pkgs/development/python-modules/logilab/constraint.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, logilab-common, six }:
+{ lib, buildPythonPackage, fetchPypi, logilab-common, six, importlib-metadata, pip }:
 
 buildPythonPackage rec {
   pname = "logilab-constraint";
@@ -9,6 +9,11 @@ buildPythonPackage rec {
     hash = "sha256-Jk6wvvcDEeHfy7dUcjbnzFIeGBYm5tXzCI26yy+t2qs=";
   };
 
+  nativeBuildInputs = [
+    importlib-metadata
+    pip
+  ];
+
   propagatedBuildInputs = [
     logilab-common six
   ];
