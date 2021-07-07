From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.distutils-extra: 2.39 -> 2.45
Date: Wed, 07 Jul 2021 11:26:09 +0000
Message-ID: <129529.patch.72593ad85996@nixpkgs.nixlore.dev>
In-Reply-To: <129529@nixpkgs.nixlore.dev>
References: <129529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129529/commits/72593ad85996c02e2072cdc19a272614a7179a06
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/distutils_extra/default.nix  | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/distutils_extra/default.nix b/pkgs/development/python-modules/distutils_extra/default.nix
index c2fbcdfe46c9..ffa49fec14df 100644
--- a/pkgs/development/python-modules/distutils_extra/default.nix
+++ b/pkgs/development/python-modules/distutils_extra/default.nix
@@ -5,17 +5,22 @@
 
 buildPythonPackage rec {
   pname = "distutils-extra";
-  version = "2.39";
+  version = "2.45";
 
   src = fetchurl {
-    url = "https://launchpad.net/python-distutils-extra/trunk/${version}/+download/python-${pname}-${version}.tar.gz";
-    sha256 = "1bv3h2p9ffbzyddhi5sccsfwrm3i6yxzn0m06fdxkj2zsvs28gvj";
+    url = "https://salsa.debian.org/python-team/modules/python-distutils-extra/-/archive/${version}/python-${pname}-${version}.tar.bz2";
+    sha256 = "1aifizd4nkvdnkwdna7i6xgjcqi1cf228bg8kmnwz67f5rflk3z8";
   };
 
+  # Tests are out-dated as the last upstream release is from 2016
+  doCheck = false;
+
+  pythonImportsCheck = [ "DistUtilsExtra" ];
+
   meta = with lib; {
-    homepage = "https://launchpad.net/python-distutils-extra";
     description = "Enhancements to Python's distutils";
-    license = licenses.gpl2;
+    homepage = "https://launchpad.net/python-distutils-extra";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ fab ];
   };
-
 }
