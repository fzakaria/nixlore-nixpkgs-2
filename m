From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python310Packages.sshfs: enable tests
Date: Tue, 14 Mar 2023 09:21:57 +0000
Message-ID: <221138.patch.a33b89aacb8d@nixpkgs.nixlore.dev>
In-Reply-To: <221138@nixpkgs.nixlore.dev>
References: <221138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221138/commits/a33b89aacb8d596feac73ecf33a5ae78c295e93c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sshfs/default.nix          | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sshfs/default.nix b/pkgs/development/python-modules/sshfs/default.nix
index b34033d0c1ea..1931c3e76109 100644
--- a/pkgs/development/python-modules/sshfs/default.nix
+++ b/pkgs/development/python-modules/sshfs/default.nix
@@ -2,8 +2,11 @@
 , asyncssh
 , bcrypt
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , fsspec
+, mock-ssh-server
+, pytest-asyncio
+, pytestCheckHook
 , setuptools-scm
 }:
 
@@ -11,11 +14,15 @@ buildPythonPackage rec {
   pname = "sshfs";
   version = "2023.1.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-syIVtAi7aPeVPJSKHdDJIArsYj0mtIAP104vR3Vb1UQ=";
+  src = fetchFromGitHub {
+    owner = "fsspec";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-TETxjBI4T8dgmtCtx/lq2LIIwyFsAMWY6xdm7+Qsjb0=";
   };
 
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
   nativeBuildInputs = [
     setuptools-scm
   ];
@@ -26,6 +33,12 @@ buildPythonPackage rec {
     fsspec
   ];
 
+  nativeCheckInputs = [
+    mock-ssh-server
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [
     "sshfs"
   ];
