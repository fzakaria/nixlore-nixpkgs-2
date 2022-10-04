From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] s2clientprotocol: 3.19.1.58600.0 -> 5.0.10.88500.0
Date: Tue, 04 Oct 2022 11:41:33 +0000
Message-ID: <194403.patch.519975d45fca@nixpkgs.nixlore.dev>
In-Reply-To: <194403@nixpkgs.nixlore.dev>
References: <194403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194403/commits/519975d45fca82444e4d137b744aada57a71751a
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/s2clientprotocol/default.nix    | 14 +++++++-------
 .../s2clientprotocol/pure-version.patch            | 13 -------------
 2 files changed, 7 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/development/python-modules/s2clientprotocol/pure-version.patch

diff --git a/pkgs/development/python-modules/s2clientprotocol/default.nix b/pkgs/development/python-modules/s2clientprotocol/default.nix
index 43c89aa9e776..98d8f9910193 100644
--- a/pkgs/development/python-modules/s2clientprotocol/default.nix
+++ b/pkgs/development/python-modules/s2clientprotocol/default.nix
@@ -1,20 +1,20 @@
 { buildPythonPackage
 , lib
-, fetchPypi
+, fetchFromGitHub
 , protobuf
 }:
 
 buildPythonPackage rec {
   pname = "s2clientprotocol";
-  version = "3.19.1.58600.0";
+  version = "5.0.10.88500.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "02jqwdfj5zpag4c5nf0707qmwk7sqm98yfgrd19rq6pi58zgl74f";
+  src = fetchFromGitHub {
+    owner = "Blizzard";
+    repo = "s2client-proto";
+    rev = "db142363be5e4da522879b8b43db69c6313bcd57";
+    hash = "sha256-wKbE5s0Xu+IHHrJQhVpWWWVo9UyVM2y9jrwUGnD+Zt0=";
   };
 
-  patches = [ ./pure-version.patch ];
-
   buildInputs = [ protobuf ];
 
   meta = {
diff --git a/pkgs/development/python-modules/s2clientprotocol/pure-version.patch b/pkgs/development/python-modules/s2clientprotocol/pure-version.patch
deleted file mode 100644
index 43675c3bb11c..000000000000
--- a/pkgs/development/python-modules/s2clientprotocol/pure-version.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/setup.py b/setup.py
-index 89131a8..19527df 100755
---- a/setup.py
-+++ b/setup.py
-@@ -13,8 +13,6 @@ from distutils.spawn import find_executable
- from setuptools import setup
- from setuptools.command.build_py import build_py
- 
--import gameversion_autogen as ver
--
- SETUP_DIR = os.path.dirname(os.path.abspath(__file__))
- PROTO_DIR = os.path.join(SETUP_DIR, 's2clientprotocol')
- 
