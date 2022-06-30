From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.importlib-resources: fix cross compile
Date: Thu, 30 Jun 2022 02:24:18 +0000
Message-ID: <179662.patch.bb656141ddd3@nixpkgs.nixlore.dev>
In-Reply-To: <179662@nixpkgs.nixlore.dev>
References: <179662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179662/commits/bb656141ddd3103cbb08d7668064483e5b250042
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/importlib-resources/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/importlib-resources/default.nix b/pkgs/development/python-modules/importlib-resources/default.nix
index 61fb5be068d3..eaa1c3ac0e51 100644
--- a/pkgs/development/python-modules/importlib-resources/default.nix
+++ b/pkgs/development/python-modules/importlib-resources/default.nix
@@ -2,6 +2,7 @@
 , isPy27
 , buildPythonPackage
 , fetchPypi
+, setuptools
 , setuptools-scm
 , importlib-metadata
 , typing ? null
@@ -22,6 +23,7 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
+    setuptools
     setuptools-scm
   ];
 
