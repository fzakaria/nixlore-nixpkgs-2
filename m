From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gdown: fix build
Date: Mon, 05 Apr 2021 23:59:28 +0000
Message-ID: <118635.patch.7e4a51394e04@nixpkgs.nixlore.dev>
In-Reply-To: <118635@nixpkgs.nixlore.dev>
References: <118635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118635/commits/7e4a51394e04a3bb57c812d96a3ac9f574d54f77
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gdown/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gdown/default.nix b/pkgs/development/python-modules/gdown/default.nix
index 9af107272854..ec2159a1647a 100644
--- a/pkgs/development/python-modules/gdown/default.nix
+++ b/pkgs/development/python-modules/gdown/default.nix
@@ -3,8 +3,9 @@
 , fetchPypi
 , filelock
 , requests
-, tqdm
 , setuptools
+, six
+, tqdm
 }:
 
 buildPythonApplication rec {
@@ -16,7 +17,13 @@ buildPythonApplication rec {
     sha256 = "4b3a1301e57bfd8dce939bf25ef8fbb4b23967fd0f878eede328bdcc41386bac";
   };
 
-  propagatedBuildInputs = [ filelock requests tqdm setuptools ];
+  propagatedBuildInputs = [
+    filelock
+    requests
+    setuptools
+    six
+    tqdm
+  ];
 
   checkPhase = ''
     $out/bin/gdown --help > /dev/null
