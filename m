From: "Manfred Kaiser" <37737811+manfred-kaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update of SSH-MITM nix module
Date: Thu, 22 Dec 2022 13:01:04 +0000
Message-ID: <207247.patch.ab726fa5838a@nixpkgs.nixlore.dev>
In-Reply-To: <207247@nixpkgs.nixlore.dev>
References: <207247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207247/commits/ab726fa5838a05c5b8d11550e1370689e586249a
X-GitHub-Login: manfred-kaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update nix module to the latest version. At the moment, the hash value for the githup repo is wrong and must be changed
---
 pkgs/development/python-modules/ssh-mitm/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ssh-mitm/default.nix b/pkgs/development/python-modules/ssh-mitm/default.nix
index ea2aa9531c59..7da81ca2a7d7 100644
--- a/pkgs/development/python-modules/ssh-mitm/default.nix
+++ b/pkgs/development/python-modules/ssh-mitm/default.nix
@@ -2,22 +2,20 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
+, argcomplete
 , colored
-, enhancements
 , packaging
 , paramiko
 , pytz
 , pyyaml
-, requests
 , rich
 , sshpubkeys
-, typeguard
 , pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "ssh-mitm";
-  version = "2.1.0";
+  version = "3.0.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -30,16 +28,14 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
+    argcomplete
     colored
-    enhancements
     packaging
     paramiko
     pytz
     pyyaml
-    requests
     rich
     sshpubkeys
-    typeguard
   ];
 
   # Module has no tests
@@ -52,7 +48,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Tool for SSH security audits";
     homepage = "https://github.com/ssh-mitm/ssh-mitm";
-    license = licenses.lgpl3Only;
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ fab ];
   };
 }
