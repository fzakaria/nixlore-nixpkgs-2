From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] vulkan-sdk: apply versions from vulkanVersions
Date: Thu, 04 May 2023 12:53:59 +0000
Message-ID: <229897.patch.1c03545e00f3@nixpkgs.nixlore.dev>
In-Reply-To: <229897@nixpkgs.nixlore.dev>
References: <229897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229897/commits/1c03545e00f393a6b1362a46191c5bd46cfb2105
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/vulkan/glslang/default.nix   | 11 +++++---
 .../vulkan/spirv-cross/default.nix            | 14 +++++++---
 .../vulkan/spirv-headers/default.nix          | 13 ++++++---
 .../vulkan/spirv-tools/default.nix            | 15 +++++++---
 .../vulkan/vulkan-extension-layer/default.nix | 17 +++++++----
 .../vulkan/vulkan-headers/default.nix         | 22 +++++++++------
 .../vulkan/vulkan-headers/update.sh           | 23 ---------------
 .../vulkan/vulkan-loader/default.nix          | 28 +++++++++++++------
 .../vulkan/vulkan-tools-lunarg/default.nix    | 16 +++++------
 .../vulkan/vulkan-tools/default.nix           | 14 +++++-----
 .../vulkan-validation-layers/default.nix      | 18 ++++++------
 .../robin-hood-hashing.nix                    |  6 ++--
 12 files changed, 109 insertions(+), 88 deletions(-)
 delete mode 100755 pkgs/development/vulkan/vulkan-headers/update.sh

diff --git a/pkgs/development/vulkan/glslang/default.nix b/pkgs/development/vulkan/glslang/default.nix
index c3ed81a839af..578cfa6a711b 100644
--- a/pkgs/development/vulkan/glslang/default.nix
+++ b/pkgs/development/vulkan/glslang/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv
+{ lib
+, stdenv
 , fetchFromGitHub
 , fetchpatch
 , bison
@@ -7,16 +8,18 @@
 , python3
 , spirv-headers
 , spirv-tools
+, vulkanVersions
 }:
+
 stdenv.mkDerivation rec {
   pname = "glslang";
-  version = "12.1.0";
+  version = vulkanVersions.glslangVersion or vulkanVersions.sdkVersion;
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "glslang";
-    rev = version;
-    hash = "sha256-U45/7G02o82EP4zh7i2Go0VCnsO1B7vxDwIokjyo5Rk=";
+    rev = vulkanVersions.glslangRev or vulkanVersions.sdkRev;
+    hash = vulkanVersions.glslangHash;
   };
 
   # These get set at all-packages, keep onto them for child drvs
diff --git a/pkgs/development/vulkan/spirv-cross/default.nix b/pkgs/development/vulkan/spirv-cross/default.nix
index c4dcd2684912..7555afb10393 100644
--- a/pkgs/development/vulkan/spirv-cross/default.nix
+++ b/pkgs/development/vulkan/spirv-cross/default.nix
@@ -1,14 +1,20 @@
-{ lib, stdenv, fetchFromGitHub, cmake, python3 }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, python3
+, vulkanVersions
+}:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spirv-cross";
-  version = "1.3.243.0";
+  version = vulkanVersions.spirvVersion or vulkanVersions.sdkVersion;
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Cross";
-    rev = "sdk-${finalAttrs.version}";
-    hash = "sha256-snxbTI4q0YQq8T5NQD3kcsN59iJnhlLiu1Fvr+fCDeQ=";
+    rev = vulkanVersions.spirvRev or vulkanVersions.sdkRev;
+    hash = vulkanVersions.spirvCrossHash;
   };
 
   nativeBuildInputs = [ cmake python3 ];
diff --git a/pkgs/development/vulkan/spirv-headers/default.nix b/pkgs/development/vulkan/spirv-headers/default.nix
index 51adb59a9176..bb41719bac33 100644
--- a/pkgs/development/vulkan/spirv-headers/default.nix
+++ b/pkgs/development/vulkan/spirv-headers/default.nix
@@ -1,14 +1,19 @@
-{ lib, stdenv, fetchFromGitHub, cmake }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, vulkanVersions
+}:
 
 stdenv.mkDerivation rec {
   pname = "spirv-headers";
-  version = "1.3.243.0";
+  version = vulkanVersions.spirvVersion or vulkanVersions.sdkVersion;
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Headers";
-    rev = "sdk-${version}";
-    hash = "sha256-VOq3r6ZcbDGGxjqC4IoPMGC5n1APUPUAs9xcRzxdyfk=";
+    rev = vulkanVersions.spirvRev or vulkanVersions.sdkRev;
+    hash = vulkanVersions.spirvHeadersHash;
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/development/vulkan/spirv-tools/default.nix b/pkgs/development/vulkan/spirv-tools/default.nix
index c9061da1c180..5a34a07bff36 100644
--- a/pkgs/development/vulkan/spirv-tools/default.nix
+++ b/pkgs/development/vulkan/spirv-tools/default.nix
@@ -1,14 +1,21 @@
-{ lib, stdenv, fetchFromGitHub, cmake, python3, spirv-headers }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, python3
+, spirv-headers
+, vulkanVersions
+}:
 
 stdenv.mkDerivation rec {
   pname = "spirv-tools";
-  version = "2023.2";
+  version = vulkanVersions.spirvVersion or vulkanVersions.sdkVersion;
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
-    rev = "v${version}";
-    hash = "sha256-l44Ru0WjROQEDNU/2YQJGti1uDZP9osRdfsXus5EGX0=";
+    rev = vulkanVersions.spirvRev or vulkanVersions.sdkRev;
+    hash = vulkanVersions.spirvToolsHash;
   };
 
   nativeBuildInputs = [ cmake python3 ];
diff --git a/pkgs/development/vulkan/vulkan-extension-layer/default.nix b/pkgs/development/vulkan/vulkan-extension-layer/default.nix
index 37de2d20aafc..ac64a2190718 100644
--- a/pkgs/development/vulkan/vulkan-extension-layer/default.nix
+++ b/pkgs/development/vulkan/vulkan-extension-layer/default.nix
@@ -1,14 +1,22 @@
-{ lib, stdenv, fetchFromGitHub, cmake, writeText, vulkan-headers, jq }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, writeText
+, vulkan-headers
+, vulkanVersions
+, jq
+}:
 
 stdenv.mkDerivation rec {
   pname = "vulkan-extension-layer";
-  version = "1.3.243.0";
+  version = vulkanVersions.vulkanToolsVersion or vulkanVersions.sdkVersion;
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-ExtensionLayer";
-    rev = "sdk-${version}";
-    hash = "sha256-hxlfSnH4M3ui5nW0Ll5rhto0DnJIHW0tJzS+p4KV0R4=";
+    rev = vulkanVersions.vulkanToolsRev or vulkanVersions.sdkRev;
+    hash = vulkanVersions.vulkanExtensionLayerHash;
   };
 
   nativeBuildInputs = [ cmake jq ];
@@ -40,6 +48,5 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     license = licenses.asl20;
     maintainers = with maintainers; [ expipiplus1 ];
-    broken = (version != vulkan-headers.version);
   };
 }
diff --git a/pkgs/development/vulkan/vulkan-headers/default.nix b/pkgs/development/vulkan/vulkan-headers/default.nix
index 68373413b30f..d6fbb33d6c74 100644
--- a/pkgs/development/vulkan/vulkan-headers/default.nix
+++ b/pkgs/development/vulkan/vulkan-headers/default.nix
@@ -1,24 +1,28 @@
-{ lib, stdenv, fetchFromGitHub, cmake }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, vulkanVersions
+}:
+
 stdenv.mkDerivation rec {
   pname = "vulkan-headers";
-  version = "1.3.243.0";
+  version = vulkanVersions.vulkanVersion or vulkanVersions.sdkVersion;
 
   nativeBuildInputs = [ cmake ];
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Headers";
-    rev = "sdk-${version}";
-    hash = "sha256-iitEA/x9QpbQrYTcV0OzBgnY6bQFhIm+mVq1ryIQ3+0=";
+    rev = vulkanVersions.vulkanRev or vulkanVersions.sdkRev;
+    hash = vulkanVersions.vulkanHeadersHash;
   };
 
-  passthru.updateScript = ./update.sh;
-
   meta = with lib; {
     description = "Vulkan Header files and API registry";
-    homepage    = "https://www.lunarg.com";
-    platforms   = platforms.unix ++ platforms.windows;
-    license     = licenses.asl20;
+    homepage = "https://www.lunarg.com";
+    platforms = platforms.unix ++ platforms.windows;
+    license = licenses.asl20;
     maintainers = [ maintainers.ralith ];
   };
 }
diff --git a/pkgs/development/vulkan/vulkan-headers/update.sh b/pkgs/development/vulkan/vulkan-headers/update.sh
deleted file mode 100755
index 9857af699e2f..000000000000
--- a/pkgs/development/vulkan/vulkan-headers/update.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nix-update
-
-set -euf -o pipefail
-
-NEW_VERSION=$(curl https://vulkan.lunarg.com/sdk/latest/linux.json | jq -r '.linux')
-
-VULKAN_SDK_PACKAGES=(
-    "vulkan-headers"
-    "spirv-headers"
-    "glslang"
-    "vulkan-loader"
-    "spirv-tools"
-    "spirv-cross"
-    "vulkan-validation-layers"
-    "vulkan-tools"
-    "vulkan-tools-lunarg"
-    "vulkan-extension-layer"
-)
-
-for P in "${VULKAN_SDK_PACKAGES[@]}"; do
-    nix-update "$P" --version "$NEW_VERSION" --commit
-done
diff --git a/pkgs/development/vulkan/vulkan-loader/default.nix b/pkgs/development/vulkan/vulkan-loader/default.nix
index 7cad0a38779e..292319c5e7d7 100644
--- a/pkgs/development/vulkan/vulkan-loader/default.nix
+++ b/pkgs/development/vulkan/vulkan-loader/default.nix
@@ -1,15 +1,27 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, libX11, libxcb
-, libXrandr, wayland, moltenvk, vulkan-headers, addOpenGLRunpath }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, libX11
+, libxcb
+, libXrandr
+, wayland
+, moltenvk
+, vulkan-headers
+, vulkanVersions
+, addOpenGLRunpath
+}:
 
 stdenv.mkDerivation rec {
   pname = "vulkan-loader";
-  version = "1.3.243.0";
+  version = vulkanVersions.vulkanVersion or vulkanVersions.sdkVersion;
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Loader";
-    rev = "sdk-${version}";
-    hash = "sha256-DqgIg0jZxzhoyYrATDQMoNN/Pav9deKdltB7L0XDqPE=";
+    rev = vulkanVersions.vulkanRev or vulkanVersions.sdkRev;
+    hash = vulkanVersions.vulkanLoaderHash;
   };
 
   patches = [ ./fix-pkgconfig.patch ];
@@ -36,9 +48,9 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "LunarG Vulkan loader";
-    homepage    = "https://www.lunarg.com";
-    platforms   = platforms.unix;
-    license     = licenses.asl20;
+    homepage = "https://www.lunarg.com";
+    platforms = platforms.unix;
+    license = licenses.asl20;
     maintainers = [ maintainers.ralith ];
     broken = (version != vulkan-headers.version);
   };
diff --git a/pkgs/development/vulkan/vulkan-tools-lunarg/default.nix b/pkgs/development/vulkan/vulkan-tools-lunarg/default.nix
index 0150f4e5c6fb..de25b5ec45fd 100644
--- a/pkgs/development/vulkan/vulkan-tools-lunarg/default.nix
+++ b/pkgs/development/vulkan/vulkan-tools-lunarg/default.nix
@@ -17,6 +17,7 @@
 , xcbutilwm
 , vulkan-headers
 , vulkan-loader
+, vulkanVersions
 , symlinkJoin
 , vulkan-validation-layers
 , writeText
@@ -25,15 +26,15 @@
 stdenv.mkDerivation rec {
   pname = "vulkan-tools-lunarg";
   # The version must match that in vulkan-headers
-  version = "1.3.243.0";
+  version = vulkanVersions.vulkanToolsVersion or vulkanVersions.sdkVersion;
 
   src = fetchFromGitHub {
-   owner = "LunarG";
-   repo = "VulkanTools";
-   rev = "sdk-${version}";
-   hash = "sha256-mvBP6wD1Z0VNLZ0mC4bA3i2IaBDtDr7K6XjHz4S3UA4=";
-   fetchSubmodules = true;
- };
+    owner = "LunarG";
+    repo = "VulkanTools";
+    rev = vulkanVersions.vulkanToolsRev or vulkanVersions.sdkRev;
+    hash = vulkanVersions.vulkanToolsLunarGHash;
+    fetchSubmodules = true;
+  };
 
   nativeBuildInputs = [ cmake python3 jq which pkg-config ];
 
@@ -102,6 +103,5 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     license = licenses.asl20;
     maintainers = [ maintainers.expipiplus1 ];
-    broken = (version != vulkan-headers.version);
   };
 }
diff --git a/pkgs/development/vulkan/vulkan-tools/default.nix b/pkgs/development/vulkan/vulkan-tools/default.nix
index 47a17158653f..aa4d44387b34 100644
--- a/pkgs/development/vulkan/vulkan-tools/default.nix
+++ b/pkgs/development/vulkan/vulkan-tools/default.nix
@@ -12,6 +12,7 @@
 , libXrandr
 , vulkan-headers
 , vulkan-loader
+, vulkanVersions
 , wayland
 , wayland-protocols
 , moltenvk
@@ -21,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vulkan-tools";
-  version = "1.3.243.0";
+  version = vulkanVersions.vulkanToolsVersion or vulkanVersions.sdkVersion;
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Tools";
-    rev = "sdk-${version}";
-    hash = "sha256-8XJON+iBEPRtuQWf1bPXyOJHRkuRLnLXgTIjk7gYQwE=";
+    rev = vulkanVersions.vulkanToolsRev or vulkanVersions.sdkRev;
+    hash = vulkanVersions.vulkanToolsHash;
   };
 
   nativeBuildInputs = [
@@ -98,11 +99,10 @@ stdenv.mkDerivation rec {
       development by enabling developers to verify their applications correct
       use of the Vulkan API.
     '';
-    homepage    = "https://github.com/KhronosGroup/Vulkan-Tools";
+    homepage = "https://github.com/KhronosGroup/Vulkan-Tools";
     hydraPlatforms = [ "x86_64-linux" "i686-linux" ];
-    platforms   = platforms.unix;
-    license     = licenses.asl20;
+    platforms = platforms.unix;
+    license = licenses.asl20;
     maintainers = [ maintainers.ralith ];
-    broken = (version != vulkan-headers.version);
   };
 }
diff --git a/pkgs/development/vulkan/vulkan-validation-layers/default.nix b/pkgs/development/vulkan/vulkan-validation-layers/default.nix
index 81be07fdcd0d..8fd6a675a280 100644
--- a/pkgs/development/vulkan/vulkan-validation-layers/default.nix
+++ b/pkgs/development/vulkan/vulkan-validation-layers/default.nix
@@ -15,26 +15,27 @@
 , spirv-headers
 , spirv-tools
 , vulkan-headers
+, vulkanVersions
 , wayland
 }:
 
 let
-  robin-hood-hashing = callPackage ./robin-hood-hashing.nix {};
+  robin-hood-hashing = callPackage ./robin-hood-hashing.nix { };
 in
 stdenv.mkDerivation rec {
   pname = "vulkan-validation-layers";
-  version = "1.3.243.0";
+  version = vulkanVersions.vulkanToolsVersion or vulkanVersions.sdkVersion;
 
   # If we were to use "dev" here instead of headers, the setupHook would be
   # placed in that output instead of "out".
-  outputs = ["out" "headers"];
+  outputs = [ "out" "headers" ];
   outputInclude = "headers";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-ValidationLayers";
-    rev = "sdk-${version}";
-    hash = "sha256-viVceH8qFz6Cl/RlMMWZnMIdzULELlnIvtPZ87ySs2M=";
+    rev = vulkanVersions.vulkanToolsRev or vulkanVersions.sdkRev;
+    hash = vulkanVersions.vulkanValidationLayerHash;
   };
 
   nativeBuildInputs = [
@@ -80,10 +81,9 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "The official Khronos Vulkan validation layers";
-    homepage    = "https://github.com/KhronosGroup/Vulkan-ValidationLayers";
-    platforms   = platforms.linux;
-    license     = licenses.asl20;
+    homepage = "https://github.com/KhronosGroup/Vulkan-ValidationLayers";
+    platforms = platforms.linux;
+    license = licenses.asl20;
     maintainers = [ maintainers.ralith ];
-    broken = (lib.all (pkg: pkg.version != version) [vulkan-headers glslang spirv-tools spirv-headers]);
   };
 }
diff --git a/pkgs/development/vulkan/vulkan-validation-layers/robin-hood-hashing.nix b/pkgs/development/vulkan/vulkan-validation-layers/robin-hood-hashing.nix
index cd08f0231ab2..ddd2f8360b09 100644
--- a/pkgs/development/vulkan/vulkan-validation-layers/robin-hood-hashing.nix
+++ b/pkgs/development/vulkan/vulkan-validation-layers/robin-hood-hashing.nix
@@ -25,9 +25,9 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "A faster, more efficient replacement for std::unordered_map / std::unordered_set";
-    homepage    = "https://github.com/martinus/robin-hood-hashing";
-    platforms   = platforms.linux;
-    license     = licenses.mit;
+    homepage = "https://github.com/martinus/robin-hood-hashing";
+    platforms = platforms.linux;
+    license = licenses.mit;
     maintainers = [ ];
   };
 }
