From: "Matthew Mazzanti" <matthew.mazzanti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx: Add missing "packaging" dependency
Date: Sat, 20 Mar 2021 18:57:27 +0000
Message-ID: <117050.patch.037249658551@nixpkgs.nixlore.dev>
In-Reply-To: <117050@nixpkgs.nixlore.dev>
References: <117050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117050/commits/037249658551cc0893529e8e248fc2bb3f5426ee
X-GitHub-Login: matthewmazzanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream sphinx has a dependency on "packaging", which is not duplicated
in the nix expression, causing build failusres on staging. Add
dependency to fix this build
---
 pkgs/development/python-modules/sphinx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index e4a3c94711fa..0eb5c3989233 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -19,6 +19,7 @@
 , whoosh
 , imagesize
 , requests
+, packaging
 , sphinxcontrib-applehelp
 , sphinxcontrib-devhelp
 , sphinxcontrib-htmlhelp
@@ -58,6 +59,7 @@ buildPythonPackage rec {
     whoosh
     imagesize
     requests
+    packaging
     sphinxcontrib-applehelp
     sphinxcontrib-devhelp
     sphinxcontrib-htmlhelp
