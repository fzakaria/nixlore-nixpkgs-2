From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python39Packages.awslambdaric: move depedency patching to right phase
Date: Sun, 08 Aug 2021 09:47:32 +0000
Message-ID: <133106.patch.240cf37b5055@nixpkgs.nixlore.dev>
In-Reply-To: <133106@nixpkgs.nixlore.dev>
References: <133106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133106/commits/240cf37b505554ba7466993b7b11682ad2dcec74
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awslambdaric/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/awslambdaric/default.nix b/pkgs/development/python-modules/awslambdaric/default.nix
index 6bb6702b1e2b..f5d282ac0ee1 100644
--- a/pkgs/development/python-modules/awslambdaric/default.nix
+++ b/pkgs/development/python-modules/awslambdaric/default.nix
@@ -13,6 +13,11 @@ buildPythonPackage rec {
     sha256 = "120qar8iaxj6dmnhjw1c40n2w06f1nyxy57dwh06xdiany698fg4";
   };
 
+  postPatch = ''
+    substituteInPlace requirements/base.txt \
+      --replace 'simplejson==3' 'simplejson~=3'
+  '';
+
   propagatedBuildInputs = [ simplejson ];
 
   nativeBuildInputs = [ autoconf automake cmake libtool perl ];
@@ -21,10 +26,6 @@ buildPythonPackage rec {
 
   dontUseCmakeConfigure = true;
 
-  preBuild = ''
-    substituteInPlace requirements/base.txt --replace 'simplejson==3' 'simplejson~=3'
-  '';
-
   checkInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "awslambdaric" "runtime_client" ];
