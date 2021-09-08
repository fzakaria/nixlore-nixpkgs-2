From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] python3Packages.tensorflow: use substituteInPlace instead of sed
Date: Wed, 08 Sep 2021 05:35:21 +0000
Message-ID: <137069.patch.228e8203c3b0@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/228e8203c3b07d8f2351c73bc6af90f6fb73cc38
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/tensorflow/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 60cdc0b9830e..77f1768d5809 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -130,11 +130,12 @@ let
 
     # Relax too strict Python packages versions dependencies.
     patchPhase = ''
-      sed -i 's/typing_extensions ~= 3.7.4/typing_extensions >= 3.7.4/' tensorflow/tools/pip_package/setup.py
-      sed -i 's/numpy ~= 1.19.2/numpy >= 1.19.2/' tensorflow/tools/pip_package/setup.py
-      sed -i 's/h5py ~= 3.1.0/h5py >= 3.1.0/' tensorflow/tools/pip_package/setup.py
-      sed -i 's/six ~= 1.15.0/six >= 1.15.0/' tensorflow/tools/pip_package/setup.py
-      sed -i 's/wheel ~= 0.35/wheel >= 0.35/' tensorflow/tools/pip_package/setup.py
+      substituteInPlace tensorflow/tools/pip_package/setup.py \
+        --replace "typing_extensions ~= 3.7.4" "typing_extensions >= 3.7.4" \
+        --replace "numpy ~= 1.19.2" "numpy >= 1.19.2" \
+        --replace "h5py ~= 3.1.0" "h5py >= 3.1.0" \
+        --replace "six ~= 1.15.0" "six >= 1.15.0" \
+        --replace "wheel ~= 0.35" "wheel >= 0.35"
     '';
 
     # On update, it can be useful to steal the changes from gentoo
