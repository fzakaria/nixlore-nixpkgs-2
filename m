From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python310Packages.laszip: 0.2.1 -> 0.2.3
Date: Thu, 03 Aug 2023 14:23:06 +0000
Message-ID: <246974.patch.20a9422c03c7@nixpkgs.nixlore.dev>
In-Reply-To: <246974@nixpkgs.nixlore.dev>
References: <246974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246974/commits/20a9422c03c7b983bfe5247a1886e997b296d3e2
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: tmontaigu/laszip-python@0.2.1...0.2.3

Changelog: https://github.com/tmontaigu/laszip-python/blob/0.2.3/Changelog.md
---
 pkgs/development/python-modules/laszip/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/laszip/default.nix b/pkgs/development/python-modules/laszip/default.nix
index 94c1dad59145..2c6f4196595f 100644
--- a/pkgs/development/python-modules/laszip/default.nix
+++ b/pkgs/development/python-modules/laszip/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchFromGitHub
 , scikit-build-core
@@ -10,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "laszip-python";
-  version = "0.2.1";
+  version = "0.2.3";
 
   format = "pyproject";
 
@@ -20,9 +21,11 @@ buildPythonPackage rec {
     owner = "tmontaigu";
     repo = pname;
     rev = version;
-    hash = "sha256-ujKoUm2Btu25T7ZrSGqjRc3NR1qqsQU8OwHQDSx8grY=";
+    hash = "sha256-MiPzL9TDCf1xnCv7apwdfcpkFnBRi4PO/atTQxqL8cw=";
   };
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=c++17";
+
   nativeBuildInputs = [
     cmake
     pybind11
