From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cudaPackages_jetson: init
Date: Fri, 07 Jul 2023 12:01:59 +0000
Message-ID: <242050.patch.679ad3d3eb20@nixpkgs.nixlore.dev>
In-Reply-To: <242050@nixpkgs.nixlore.dev>
References: <242050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242050/commits/679ad3d3eb2082a31a68951a4a4f57dfbbcdf28b
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/flags.nix     | 12 +++++++-----
 .../cudatoolkit/redist/build-cuda-redist-package.nix |  2 +-
 pkgs/top-level/all-packages.nix                      | 12 ++++++++++++
 3 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
index 3b88ebc708b4..e7ef444e52f8 100644
--- a/pkgs/development/compilers/cudatoolkit/flags.nix
+++ b/pkgs/development/compilers/cudatoolkit/flags.nix
@@ -1,6 +1,8 @@
 { config
-, lib
+, cudaCapabilities ? (config.cudaCapabilities or null)
+, cudaForwardCompat ? (config.cudaForwardCompat or true)
 , cudaVersion
+, lib
 }:
 
 # Type aliases
@@ -14,13 +16,13 @@ let
   # from improved performance, reduced file size, or greater hardware support by
   # passing a configuration based on your specific GPU environment.
   #
-  # config.cudaCapabilities :: List Capability
+  # cudaCapabilities :: List Capability
   # List of hardware generations to build.
   # E.g. [ "8.0" ]
   # Currently, the last item is considered the optional forward-compatibility arch,
   # but this may change in the future.
   #
-  # config.cudaForwardCompat :: Bool
+  # cudaForwardCompat :: Bool
   # Whether to include the forward compatibility gencode (+PTX)
   # to support future GPU generations.
   # E.g. true
@@ -165,6 +167,6 @@ assert (formatCapabilities { cudaCapabilities = [ "7.5" "8.6" ]; }) == {
   # dropDot :: String -> String
   inherit dropDot;
 } // formatCapabilities {
-  cudaCapabilities = config.cudaCapabilities or defaultCapabilities;
-  enableForwardCompat = config.cudaForwardCompat or true;
+  cudaCapabilities = if cudaCapabilities == null then defaultCapabilities else cudaCapabilities;
+  enableForwardCompat = cudaForwardCompat;
 }
diff --git a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
index 8d741394c15b..a43ff468b0f7 100644
--- a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
+++ b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
@@ -13,7 +13,7 @@ attrs:
 let
   systemToManifestAttribute = {
     "x86_64-linux" = [ "linux-x86_64" ];
-    "aarch64-linux" = [ "linux-aarch64" "linux-sbsa" ];
+    "aarch64-linux" = [ "linux-sbsa" "linux-aarch64" ];
     "powerpc64le-linux" = [ "linux-ppc64le" ];
   };
   systemToManifestAttributeOrDefault = default: system:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6fac932b641..5bd87c29fb9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6870,6 +6870,18 @@ with pkgs;
   cudaPackages_12_2 = callPackage ./cuda-packages.nix { cudaVersion = "12.2"; };
   cudaPackages_12 = cudaPackages_12_0;
 
+  cudaPackages_jetson = cudaPackages_11.overrideScope' (cuda-final: cuda-prev: {
+    cudaFlags = cuda-prev.cudaFlags.override {
+      cudaCapabilities = [
+        "5.3"
+        "6.2"
+        "7.2"
+        "8.7"
+      ];
+    };
+    manifestAttribute = if hostPlatform.system == "aarch64-linux" then "linux-aarch64" else null;
+  });
+
   # TODO: try upgrading once there is a cuDNN release supporting CUDA 12. No
   # such cuDNN release as of 2023-01-10.
   cudaPackages = recurseIntoAttrs cudaPackages_11;
