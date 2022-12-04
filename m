From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.nixpkgs: drop
Date: Sun, 04 Dec 2022 00:07:31 +0000
Message-ID: <204371.patch.37c9c9a93fc7@nixpkgs.nixlore.dev>
In-Reply-To: <204371@nixpkgs.nixlore.dev>
References: <204371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204371/commits/37c9c9a93fc7c7acfb927ebc5b9fb40c89b19aff
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package depends on pythonix, which has been archived upstream.

The pythonix package depends on nix<2.4 and since nix 2.3 is going to be
removed it cannot be supported anymore.
---
 .../python-modules/nixpkgs/default.nix        | 33 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/development/python-modules/nixpkgs/default.nix

diff --git a/pkgs/development/python-modules/nixpkgs/default.nix b/pkgs/development/python-modules/nixpkgs/default.nix
deleted file mode 100644
index acebe5d758f7..000000000000
--- a/pkgs/development/python-modules/nixpkgs/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pbr
-, pythonix
-, pythonAtLeast
-}:
-
-buildPythonPackage rec {
-  pname = "nixpkgs";
-  version = "0.2.4";
-  disabled = ! pythonAtLeast "3.5";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0dlvq4bpamhlva86042wlc0xxfsxlpdgm2adfb1c6y3vjgbm0nvd";
-  };
-
-  buildInputs = [ pbr ];
-  propagatedBuildInputs = [ pythonix ];
-
-  # does not have any tests
-  doCheck = false;
-  pythonImportsCheck = [ "nixpkgs" ];
-
-  meta = with lib; {
-    description = "Allows to `from nixpkgs import` stuff in interactive Python sessions";
-    homepage = "https://github.com/t184256/nixpkgs-python-importer";
-    license = licenses.mit;
-    maintainers = with maintainers; [ t184256 ];
-  };
-
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 6c529b52e1ac..b7b109c3954f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -237,6 +237,7 @@ mapAliases ({
   net2grid = gridnet; # add 2022-04-22
   nghttp2 = throw "in 1.52.0 removed deprecated python bindings."; # added 2023-06-08
   ninja-python = ninja; # add 2022-08-03
+  nixpkgs = throw "nixpkgs has been removed, because it was relying on pythonix, which is incompatible with nix>2.3 and has been removed."; # added 2023-10-17
   nose-cover3 = throw "nose-cover3 has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; # added 2022-02-16
   nose_progressive = throw "nose_progressive has been removed, it was using setuptools 2to3 translation feature, which has been removed in setuptools 58"; #added 2023-02-21
   notifymuch = throw "notifymuch has been promoted to a top-level attribute"; # added 2022-10-02
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dfd31b4e57dd..d03d779c5313 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8063,8 +8063,6 @@ self: super: with self; {
     inherit (pkgs) nix;
   };
 
-  nixpkgs = callPackage ../development/python-modules/nixpkgs { };
-
   nixpkgs-pytools = callPackage ../development/python-modules/nixpkgs-pytools { };
 
   nix-prefetch-github = callPackage ../development/python-modules/nix-prefetch-github { };
