From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pysideShiboken: use fetchFromGitHub
Date: Tue, 20 Oct 2020 06:07:31 +0000
Message-ID: <101121.patch.f753ebc42c52@nixpkgs.nixlore.dev>
In-Reply-To: <101121@nixpkgs.nixlore.dev>
References: <101121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101121/commits/f753ebc42c5236c3700241f62c42ee1c3d25094e
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyside/shiboken.nix        | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pyside/shiboken.nix b/pkgs/development/python-modules/pyside/shiboken.nix
index 29dba5e8f5ec..b0c3368e070b 100644
--- a/pkgs/development/python-modules/pyside/shiboken.nix
+++ b/pkgs/development/python-modules/pyside/shiboken.nix
@@ -1,29 +1,30 @@
-{ lib, fetchurl, buildPythonPackage
+{ lib, fetchFromGitHub, buildPythonPackage
 , cmake
+, isPy35
+, isPy36
+, isPy37
+, isPy3k
 , libxml2
-, pkg-config
 , libxslt
+, pkg-config
 , pysideApiextractor
 , pysideGeneratorrunner
 , python
-, sphinx
 , qt4
-, isPy3k
-, isPy35
-, isPy36
-, isPy37
+, sphinx
 }:
 
 buildPythonPackage rec {
   pname = "pyside-shiboken";
   version = "1.2.4";
-  disabled = !isPy3k;
-
   format = "other";
+  disabled = !isPy3k;
 
-  src = fetchurl {
-    url = "https://github.com/PySide/Shiboken/archive/${version}.tar.gz";
-    sha256 = "1536f73a3353296d97a25e24f9554edf3e6a48126886f8d21282c3645ecb96a4";
+  src = fetchFromGitHub {
+    owner = "PySide";
+    repo = "Shiboken";
+    rev = version;
+    sha256 = "0x2lyg52m6a0vn0665pgd1z1qrydglyfxxcggw6xzngpnngb6v5v";
   };
 
   enableParallelBuilding = true;
