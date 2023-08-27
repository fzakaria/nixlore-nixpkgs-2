From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.opentsne: add missing build dependencies
Date: Sun, 27 Aug 2023 08:41:03 +0000
Message-ID: <251736.patch.3e33d2227448@nixpkgs.nixlore.dev>
In-Reply-To: <251736@nixpkgs.nixlore.dev>
References: <251736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251736/commits/3e33d2227448296633b861ce62551d612bd8c8ba
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opentsne/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/opentsne/default.nix b/pkgs/development/python-modules/opentsne/default.nix
index beab3b0d5e6d3..9fc3c7fe8143f 100644
--- a/pkgs/development/python-modules/opentsne/default.nix
+++ b/pkgs/development/python-modules/opentsne/default.nix
@@ -3,11 +3,13 @@
 , fetchFromGitHub
 , cython
 , numpy
+, oldest-supported-numpy
 , scipy
 , scikit-learn
 , pytestCheckHook
 , nix-update-script
 , setuptools
+, wheel
 }:
 
 let
@@ -23,8 +25,14 @@ let
       hash = "sha256-L5Qx6dMJlXF3EaWwlFTQ3dkhGXc5PvQBXYJo+QO+Hxc=";
     };
 
+    nativeBuildInputs = [
+      cython
+      oldest-supported-numpy
+      setuptools
+      wheel
+    ];
+
     propagatedBuildInputs = [ numpy scipy scikit-learn ];
-    nativeBuildInputs = [ cython setuptools ];
 
     pythonImportsCheck = [ "openTSNE" ];
     doCheck = false;
