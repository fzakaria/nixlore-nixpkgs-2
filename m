From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cudaPackages_11_8: aarch64-linux support
Date: Thu, 06 Oct 2022 19:27:10 +0000
Message-ID: <194791.patch.408f9eeced61@nixpkgs.nixlore.dev>
In-Reply-To: <194791@nixpkgs.nixlore.dev>
References: <194791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194791/commits/408f9eeced6152b93bb64ebc1722cec0a6eb74c6
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../redist/build-cuda-redist-package.nix      | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
index 9bbd7ea1da11..f736f56eed8e 100644
--- a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
+++ b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
@@ -9,8 +9,21 @@ pname:
 attrs:
 
 let
-  arch = "linux-x86_64";
-in stdenv.mkDerivation {
+  # (concatStringsSep "-") after reverseList after (split "-")
+  nixToNvidia = {
+    "x86_64-linux" = "linux-x86_64";
+    "aarch64-linux" = "linux-aarch64";
+  };
+
+  # Intersection of nixToNvidia and the manifest
+  distributedPlatforms = lib.filterAttrs
+    (nixArch: nvArch: builtins.hasAttr nvArch attrs)
+    nixToNvidia;
+
+  # Not evaluated unless hostPlatform is in the meta.platforms list
+  arch = nixToNvidia.${stdenv.hostPlatform.system};
+in
+stdenv.mkDerivation {
   inherit pname;
   inherit (attrs) version;
 
@@ -46,6 +59,6 @@ in stdenv.mkDerivation {
   meta = {
     description = attrs.name;
     license = lib.licenses.unfree;
-    platforms = lib.optionals (lib.hasAttr arch attrs) [ "x86_64-linux" ];
+    platforms = lib.attrNames distributedPlatforms;
   };
 }
