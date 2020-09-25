From: "ccellado" <annplague@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixes
Date: Fri, 25 Sep 2020 22:46:28 +0000
Message-ID: <98810.patch.81c3d7c063e3@nixpkgs.nixlore.dev>
In-Reply-To: <98810@nixpkgs.nixlore.dev>
References: <98810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98810/commits/81c3d7c063e3f46daab2dfaa95f8f86c30519a86
X-GitHub-Login: ccellado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvips/default.nix | 2 +-
 pkgs/top-level/python-packages.nix                 | 6 ++----
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyvips/default.nix b/pkgs/development/python-modules/pyvips/default.nix
index 32d04825e1a2..575fb8206170 100644
--- a/pkgs/development/python-modules/pyvips/default.nix
+++ b/pkgs/development/python-modules/pyvips/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   pythonImportsCheck = [ "pyvips" ];
-  
+
   preConfigure = ''
     export PKG_CONFIG_PATH="${vips.dev}/lib/pkgconfig:${glib.dev}/lib/pkgconfig"
   '';
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4a0dbf5ba192..d71ff1dbf4c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5507,13 +5507,11 @@ in {
 
   pytest-dependency = callPackage ../development/python-modules/pytest-dependency { };
 
-
   pyviz-comms = callPackage ../development/python-modules/pyviz-comms { };
-  
+
   pyvips = callPackage ../development/python-modules/pyvips { };
-  
-  pytest-django = callPackage ../development/python-modules/pytest-django { };
 
+  pytest-django = callPackage ../development/python-modules/pytest-django { };
 
   pytest-doctestplus = callPackage ../development/python-modules/pytest-doctestplus { };
 
