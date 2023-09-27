From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3Packages.pyramid_exclog: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:35 +0000
Message-ID: <257527.patch.3122b0f3eedd@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/3122b0f3eedddcf1010e6460ac054e3d4b2130e6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyramid_exclog/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyramid_exclog/default.nix b/pkgs/development/python-modules/pyramid_exclog/default.nix
index 61a95bae84e2..73b8e7418d11 100644
--- a/pkgs/development/python-modules/pyramid_exclog/default.nix
+++ b/pkgs/development/python-modules/pyramid_exclog/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, setuptools
 , pyramid
 }:
 
@@ -13,7 +14,10 @@ buildPythonPackage rec {
     hash = "sha256-Tl2rYH/GifNfB9w4nG9UIqAQz0O6kujCED/4iZnPKDw=";
   };
 
-  propagatedBuildInputs = [ pyramid ];
+  propagatedBuildInputs = [
+    setuptools # needed for 'pkg_resources'
+    pyramid
+  ];
 
   pythonImportsCheck = [ "pyramid_exclog" ];
 
