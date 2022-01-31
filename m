From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mask-rcnn: move `tensorflow` to `checkInputs`
Date: Mon, 31 Jan 2022 23:57:03 +0000
Message-ID: <157611.patch.d40ad0c513cc@nixpkgs.nixlore.dev>
In-Reply-To: <157611@nixpkgs.nixlore.dev>
References: <157611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157611/commits/d40ad0c513ccb2fab519dde278e31020c0a19f53
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mask-rcnn/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mask-rcnn/default.nix b/pkgs/development/python-modules/mask-rcnn/default.nix
index 2ef6ff5c56d9..316df09385bc 100644
--- a/pkgs/development/python-modules/mask-rcnn/default.nix
+++ b/pkgs/development/python-modules/mask-rcnn/default.nix
@@ -56,9 +56,10 @@ buildPythonPackage rec {
     pillow
     scikitimage
     scipy
-    tensorflow
   ];
 
+  checkInputs = [ tensorflow ];
+
   meta = with lib; {
     description = "Mask R-CNN for object detection and instance segmentation on Keras and TensorFlow";
     homepage = "https://github.com/matterport/Mask_RCNN";
