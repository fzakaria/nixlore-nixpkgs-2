From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.dm-sonnet: fix build
Date: Tue, 23 May 2023 10:23:56 +0000
Message-ID: <233589.patch.a5f795f79e47@nixpkgs.nixlore.dev>
In-Reply-To: <233589@nixpkgs.nixlore.dev>
References: <233589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233589/commits/a5f795f79e47adc4ed7148624ffff227f04be7eb
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dm-sonnet/default.nix            | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dm-sonnet/default.nix b/pkgs/development/python-modules/dm-sonnet/default.nix
index 0f1518d6e5a0..1947a07b835a 100644
--- a/pkgs/development/python-modules/dm-sonnet/default.nix
+++ b/pkgs/development/python-modules/dm-sonnet/default.nix
@@ -1,10 +1,11 @@
 { lib
-, absl-py
 , buildPythonPackage
+, click
 , dm-tree
 , docutils
 , etils
 , fetchFromGitHub
+, fetchpatch
 , numpy
 , pythonOlder
 , tabulate
@@ -27,6 +28,14 @@ buildPythonPackage rec {
     hash = "sha256-YSMeH5ZTfP1OdLBepsxXAVczBG/ghSjCWjoz/I+TFl8=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "replace-np-bool-with-np-bool_.patch";
+      url = "https://github.com/deepmind/sonnet/commit/df5d099d4557a9a81a0eb969e5a81ed917bcd612.patch";
+      hash = "sha256-s7abl83osD4wa0ZhqgDyjqQ3gagwGYCdQifwFqhNp34=";
+    })
+  ];
+
   propagatedBuildInputs = [
     dm-tree
     etils
@@ -42,7 +51,9 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    click
     docutils
+    tensorflow
     tensorflow-datasets
   ];
 
