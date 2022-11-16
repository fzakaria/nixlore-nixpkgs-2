From: "roblabla" <unfiltered@roblab.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tensorflow-bin: Support macos arm64
Date: Wed, 16 Nov 2022 01:41:50 +0000
Message-ID: <201421.patch.12eaa16a60cc@nixpkgs.nixlore.dev>
In-Reply-To: <201421@nixpkgs.nixlore.dev>
References: <201421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201421/commits/12eaa16a60cc416459cf39312b10b0cb85a9756d
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While upstream Tensorflow does not provide binary releases of tensorflow
for ARM64 macOS, Apple does, through the tensorflow-macos pypi package.
This MR adds support to tensorflow-bin by using this package.
---
 pkgs/development/python-modules/tensorflow/bin.nix   |  8 +++++---
 .../python-modules/tensorflow/binary-hashes.nix      | 12 ++++++++++++
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index 96f54632069e..4fb430d155a1 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -51,7 +51,7 @@ in buildPythonPackage {
 
   src = let
     pyVerNoDot = lib.strings.stringAsChars (x: if x == "." then "" else x) python.pythonVersion;
-    platform = if stdenv.isDarwin then "mac" else "linux";
+    platform = if stdenv.isDarwin && stdenv.isAarch64 then "macarm" else if stdenv.isDarwin then "mac" else "linux";
     unit = if cudaSupport then "gpu" else "cpu";
     key = "${platform}_py_${pyVerNoDot}_${unit}";
   in fetchurl packages.${key};
@@ -112,7 +112,9 @@ in buildPythonPackage {
         -e "/Requires-Dist: tensorflow-io-gcs-filesystem/d"
     )
     wheel pack ./unpacked/tensorflow*
-    mv *.whl $orig_name # avoid changes to the _os_arch.whl suffix
+    if [[ ! -e $orig_name ]]; then
+        mv *.whl $orig_name # avoid changes to the _os_arch.whl suffix
+    fi
 
     popd
   '';
@@ -197,6 +199,6 @@ in buildPythonPackage {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.asl20;
     maintainers = with maintainers; [ jyp abbradar cdepillabout ];
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
   };
 }
diff --git a/pkgs/development/python-modules/tensorflow/binary-hashes.nix b/pkgs/development/python-modules/tensorflow/binary-hashes.nix
index b2ce20d93486..51737619e5bf 100644
--- a/pkgs/development/python-modules/tensorflow/binary-hashes.nix
+++ b/pkgs/development/python-modules/tensorflow/binary-hashes.nix
@@ -48,4 +48,16 @@ mac_py_310_cpu = {
   url = "https://storage.googleapis.com/tensorflow/mac/cpu/tensorflow-2.9.1-cp310-cp310-macosx_10_14_x86_64.whl";
   sha256 = "0baq0djx8vhn8d75wyf82m6iqgfxwcrgg4xcvlr20m4x9bmysxrc";
 };
+macarm_py_310_cpu = {
+  url = "https://files.pythonhosted.org/packages/e4/84/45714d6497ced8de8c3f6105d071147f8f20de18114685de40c5cb9d6069/tensorflow_macos-2.9.1-cp310-cp310-macosx_11_0_arm64.whl";
+  sha256 = "1xy87cw4dbb41q8246fllspjb1j071gn67xxl8912nm672zdgdyg";
+};
+macarm_py_39_cpu = {
+  url = "https://files.pythonhosted.org/packages/3a/ae/b8eda20c9dfe04b99997cd4595599449592b6c0a4c0dc55114800768f093/tensorflow_macos-2.9.1-cp39-cp39-macosx_11_0_arm64.whl";
+  sha256 = "1nb1aszbmbawp0rvvvar48ndyjw8lg68c3p24qgj741qpzj28fmj";
+};
+macarm_py_38_cpu = {
+  url = "https://files.pythonhosted.org/packages/5e/87/1c81905cbae192764595b7d1d09da15bee9aeb8c0bf37197724160ab98be/tensorflow_macos-2.9.1-cp38-cp38-macosx_11_0_arm64.whl";
+  sha256 = "16l4vgi4dl7bpp51x31ixkc1hvx48wbzvldr7xr1lcad6wsngbb9";
+};
 }
