From: "Rehno Lindeque" <errantkid@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] torchdata: add zlib to rpath
Date: Sun, 21 Aug 2022 18:42:38 +0000
Message-ID: <187779.patch.a1156b95f9eb@nixpkgs.nixlore.dev>
In-Reply-To: <187779@nixpkgs.nixlore.dev>
References: <187779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187779/commits/a1156b95f9ebc9dec2f0b7f9f19dbe5473d26839
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchdata/bin.nix            | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/python-modules/torchdata/bin.nix b/pkgs/development/python-modules/torchdata/bin.nix
index 7c5da2e19c49..1f1746a079f1 100644
--- a/pkgs/development/python-modules/torchdata/bin.nix
+++ b/pkgs/development/python-modules/torchdata/bin.nix
@@ -4,6 +4,9 @@
 , python
 , stdenv
 
+# Native build inputs
+, patchelf
+
 # Propagated build inputs
 , portalocker
 , pytorch
@@ -31,6 +34,10 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7" || pythonAtLeast "3.11";
 
+  nativeBuildInputs = [
+    patchelf
+  ];
+
   propagatedBuildInputs = [
     pytorch
     requests
@@ -38,6 +45,16 @@ buildPythonPackage rec {
     urllib3
   ];
 
+  postFixup = let
+    rpath = lib.makeLibraryPath [ zlib ];
+  in ''
+    find $out/${python.sitePackages}/torchdata -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
+      echo "setting rpath for $lib..."
+      patchelf --set-rpath "${rpath}:$out/${python.sitePackages}/torch/lib" "$lib"
+    done
+  '';
+
+
   pythonImportsCheck = [ "torchdata" ];
 
   meta = with lib; {
