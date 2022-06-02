From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.transip: remove
Date: Thu, 02 Jun 2022 13:33:52 +0000
Message-ID: <175939.patch.94699db5fe77@nixpkgs.nixlore.dev>
In-Reply-To: <175939@nixpkgs.nixlore.dev>
References: <175939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175939/commits/94699db5fe7723646a00745a8334f10ddebbb910
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was only imported for pkgs.lexicon and this uses poetry2nix for
now.
---
 .../python-modules/transip/default.nix        | 51 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 53 deletions(-)
 delete mode 100644 pkgs/development/python-modules/transip/default.nix

diff --git a/pkgs/development/python-modules/transip/default.nix b/pkgs/development/python-modules/transip/default.nix
deleted file mode 100644
index ff37464a0f34..000000000000
--- a/pkgs/development/python-modules/transip/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, requests
-, cryptography
-, suds-jurko
-, pytestCheckHook
-, pythonOlder
-}:
-
-buildPythonPackage rec {
-  pname = "transip";
-  version = "2.0.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.5";
-
-  src = fetchFromGitHub {
-    owner = "benkonrath";
-    repo = "transip-api";
-    rev = "v${version}";
-    hash = "sha256-J/zcDapry8pm1zozzCDzrQED7vvCR6yoE4NcduBFfZQ=";
-  };
-
-  propagatedBuildInputs = [
-    requests
-    cryptography
-    suds-jurko
-  ];
-
-  checkInputs = [
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # Constructor tests require network access
-    "test_constructor"
-    "testConstructor"
-  ];
-
-  pythonImportsCheck = [
-    "transip"
-  ];
-
-  meta = with lib; {
-    description = "TransIP API Connector";
-    homepage = "https://github.com/benkonrath/transip-api";
-    license = licenses.mit;
-    maintainers = with maintainers; [ flyfloh ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2dfd23222dd..6982c2687fe3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10526,8 +10526,6 @@ in {
 
   transforms3d = callPackage ../development/python-modules/transforms3d { };
 
-  transip = callPackage ../development/python-modules/transip { };
-
   transitions = callPackage ../development/python-modules/transitions { };
 
   translatepy = callPackage ../development/python-modules/translatepy { };
