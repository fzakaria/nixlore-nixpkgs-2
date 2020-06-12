From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydicom: 1.4.2 -> 2.0.0
Date: Fri, 12 Jun 2020 15:21:27 +0000
Message-ID: <90191.patch.4be357501f97@nixpkgs.nixlore.dev>
In-Reply-To: <90191@nixpkgs.nixlore.dev>
References: <90191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90191/commits/4be357501f97e8a0927cb42278ac747b105e5127
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydicom/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
index 6f4e4c97fd1c..0ab2ca05affa 100644
--- a/pkgs/development/python-modules/pydicom/default.nix
+++ b/pkgs/development/python-modules/pydicom/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , buildPythonPackage
+, isPy27
 , fetchPypi
 , pytest
 , pytestrunner
@@ -8,12 +9,14 @@
 }:
 
 buildPythonPackage rec {
-  version = "1.4.2";
+  version = "2.0.0";
   pname = "pydicom";
 
+  disabled = isPy27;
+
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1483hv74fhfk4q18r4rda7yixqqdxrd1djzp3492s81ykxd4k24l";
+    sha256 = "0w3l5bf01dbyr3rp5an5dxvhqxzvd2p530s9kx1yy5f42pvr2k2r";
   };
 
   propagatedBuildInputs = [ numpy pillow ];
