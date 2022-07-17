From: "Jocelyn Thode" <jocelyn.thode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "taxi: init at 6.1.1"
Date: Sun, 17 Jul 2022 13:38:43 +0000
Message-ID: <181852.patch.6ed91c17de8d@nixpkgs.nixlore.dev>
In-Reply-To: <181852@nixpkgs.nixlore.dev>
References: <181852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181852/commits/6ed91c17de8dd4935d76218891b58bb8112dc6aa
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 55a75ebc44873dcee1d48ef8646c3f00c9481fb1.
---
 .../python-modules/taxi/default.nix           | 37 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 41 deletions(-)
 delete mode 100644 pkgs/development/python-modules/taxi/default.nix

diff --git a/pkgs/development/python-modules/taxi/default.nix b/pkgs/development/python-modules/taxi/default.nix
deleted file mode 100644
index a0ccf0167cf8..000000000000
--- a/pkgs/development/python-modules/taxi/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, appdirs
-, requests
-, click
-, setuptools
-, backends ? [ ]
-}:
-
-buildPythonPackage rec {
-  pname = "taxi";
-  version = "6.1.1";
-
-  src = fetchPypi {
-    inherit version;
-    pname = "taxi";
-    sha256 = "b2562ed58bd6eae7896f4f8e48dbee9845cd2d452b26dd15c26f839b4864cb02";
-  };
-
-  # No tests in pypy package
-  doCheck = false;
-
-  propagatedBuildInputs = [
-    appdirs
-    requests
-    click
-    setuptools
-  ] ++ backends;
-
-  meta = with lib; {
-    homepage = "https://github.com/sephii/taxi/";
-    description = "Timesheeting made easy";
-    license = licenses.wtfpl;
-    maintainers = with maintainers; [ jocelynthode ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44f895c0e448..66a153804cba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29110,8 +29110,6 @@ with pkgs;
 
   taxi = callPackage ../applications/networking/ftp/taxi { };
 
-  taxi-cli = with python3Packages; toPythonApplication taxi;
-
   librep = callPackage ../development/libraries/librep { };
 
   rep-gtk = callPackage ../development/libraries/rep-gtk { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff5c109d671f..824f4f3d5642 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10404,8 +10404,6 @@ in {
 
   tatsu = callPackage ../development/python-modules/tatsu { };
 
-  taxi = callPackage ../development/python-modules/taxi { };
-
   tblib = callPackage ../development/python-modules/tblib { };
 
   tbm-utils = callPackage ../development/python-modules/tbm-utils { };
