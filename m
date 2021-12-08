From: "Adson Cicilioti" <eu@adsonagencia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] clickgen: run tests with pytestCheckHook
Date: Wed, 08 Dec 2021 02:39:17 +0000
Message-ID: <149503.patch.df0c6748909e@nixpkgs.nixlore.dev>
In-Reply-To: <149503@nixpkgs.nixlore.dev>
References: <149503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149503/commits/df0c6748909e5aff6bc6e10b33959890259e4a04
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2d91877c3778bdf8223ccd9899cc5f6c7cf13d56)
---
 pkgs/development/python-modules/clickgen/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/clickgen/default.nix b/pkgs/development/python-modules/clickgen/default.nix
index 141fd4569b52..a85cee778b0b 100644
--- a/pkgs/development/python-modules/clickgen/default.nix
+++ b/pkgs/development/python-modules/clickgen/default.nix
@@ -6,6 +6,7 @@
 , libXcursor
 , libpng
 , python
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -29,9 +30,7 @@ buildPythonPackage rec {
     install -m644 clickgen/xcursorgen.so $out/${python.sitePackages}/clickgen/xcursorgen.so
   '';
 
-  # Tests fail with ${bitmap_error}.
-  # Application works normally if tests are disabled
-  doCheck = false;
+  checkInputs = [ pytestCheckHook ];
 
   meta = with lib; {
     homepage = "https://github.com/ful1e5/clickgen";
