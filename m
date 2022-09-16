From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vladimir.cunat@nic.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reportlab: drop tests on aarch64-darwin
Date: Fri, 16 Sep 2022 08:14:58 +0000
Message-ID: <191460.patch.fdf48df5bb6f@nixpkgs.nixlore.dev>
In-Reply-To: <191460@nixpkgs.nixlore.dev>
References: <191460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191460/commits/fdf48df5bb6fb78acc73efa876b7e443c99a6272
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reportlab/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
index 58b80d89c8e6..9eca915b58fe 100644
--- a/pkgs/development/python-modules/reportlab/default.nix
+++ b/pkgs/development/python-modules/reportlab/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , buildPythonPackage
 , fetchPypi
 , freetype
@@ -37,7 +38,8 @@ in buildPythonPackage rec {
     rm tests/test_graphics_charts.py
   '';
 
-  checkPhase = ''
+  # Tests on aarch64-darwin suddenly started to complain about (expired?) certificates.
+  checkPhase = lib.optionalString (stdenv.system != "aarch64-darwin") ''
     cd tests
     LC_ALL="en_US.UTF-8" ${python.interpreter} runAll.py
   '';
