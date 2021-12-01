From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [21.11] python3Packages.tensorflow: patch for compatibility with h5py 3.0.0+
Date: Wed, 01 Dec 2021 13:26:43 +0000
Message-ID: <148148.patch.3ffa5512dc63@nixpkgs.nixlore.dev>
In-Reply-To: <148148@nixpkgs.nixlore.dev>
References: <148148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148148/commits/3ffa5512dc638bcccfcc29ee35cd36c7e0a72fbe
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index e088dec77994..b9e5bb0c2344 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -361,6 +361,12 @@ in buildPythonPackage {
   # https://github.com/tensorflow/tensorflow/blob/v1.7.1/tensorflow/tools/pip_package/setup.py#L79
   postInstall = ''
     rm $out/bin/tensorboard
+  ''
+  # Workaround https://github.com/tensorflow/tensorflow/issues/44467#issuecomment-720042186
+  + ''
+    substituteInPlace "$out"/${python.sitePackages}/tensorflow/python/keras/saving/hdf5_format.py \
+      --replace ".decode('utf-8')" "" \
+      --replace ".decode('utf8')" ""
   '';
 
   setupPyGlobalFlags = [ "--project_name ${pname}" ];
