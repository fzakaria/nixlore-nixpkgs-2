From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.easysnmp: drop
Date: Sat, 10 Dec 2022 09:52:40 +0000
Message-ID: <205430.patch.b56650507918@nixpkgs.nixlore.dev>
In-Reply-To: <205430@nixpkgs.nixlore.dev>
References: <205430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205430/commits/b56650507918e7f217060fe7f348770b346f98ca
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaf package that doesn't build on supported python versions.
---
 .../python-modules/easysnmp/default.nix       | 55 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 57 deletions(-)
 delete mode 100644 pkgs/development/python-modules/easysnmp/default.nix

diff --git a/pkgs/development/python-modules/easysnmp/default.nix b/pkgs/development/python-modules/easysnmp/default.nix
deleted file mode 100644
index c55bf52a6643..000000000000
--- a/pkgs/development/python-modules/easysnmp/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib
-, buildPythonPackage
-, pythonAtLeast
-, fetchFromGitHub
-, net-snmp
-, openssl
-, pytest
-, pytest-cov
-, pytest-flake8
-, pytest-sugar
-, termcolor
-}:
-
-buildPythonPackage rec {
-  pname = "easysnmp";
-  version = "0.2.5";
-
-  # See https://github.com/kamakazikamikaze/easysnmp/issues/108
-  disabled = pythonAtLeast "3.7";
-
-  src = fetchFromGitHub {
-    owner = "kamakazikamikaze";
-    repo = pname;
-    rev = version;
-    sha256 = "1si9iyxqj6z22jzn6m93lwpinsqn20lix2py3jm3g3fmwawkd735";
-  };
-
-  checkInputs = [
-    pytest
-    pytest-cov
-    pytest-flake8
-    pytest-sugar
-    termcolor
-  ];
-
-  buildInputs = [
-    net-snmp
-    openssl
-  ];
-
-  buildPhase = ''
-    python setup.py build bdist_wheel --basedir=${lib.getBin net-snmp}/bin
-  '';
-
-  # Unable to get tests to pass, even running by hand. The pytest tests have
-  # become stale.
-  doCheck = false;
-
-  meta = with lib; {
-    description = "A blazingly fast and Pythonic SNMP library based on the official Net-SNMP bindings";
-    homepage = "https://easysnmp.readthedocs.io/en/latest/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ WhittlesJr ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1d4279cc6646..643b99011b8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2832,8 +2832,6 @@ self: super: with self; {
 
   EasyProcess = callPackage ../development/python-modules/easyprocess { };
 
-  easysnmp = callPackage ../development/python-modules/easysnmp { };
-
   easy-thumbnails = callPackage ../development/python-modules/easy-thumbnails { };
 
   easywatch = callPackage ../development/python-modules/easywatch { };
