From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libplacebo: fixup glslang headers path
Date: Thu, 07 Jan 2021 22:28:49 +0000
Message-ID: <108727.patch.f44ed8abd41d@nixpkgs.nixlore.dev>
In-Reply-To: <108727@nixpkgs.nixlore.dev>
References: <108727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108727/commits/f44ed8abd41d7fcd86a632ffb9c800f4665decbe
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/NixOS/nixpkgs/issues/108723

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/development/libraries/libplacebo/default.nix   |  4 ++++
 .../libraries/libplacebo/glsl-import.patch          | 13 +++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/libraries/libplacebo/glsl-import.patch

diff --git a/pkgs/development/libraries/libplacebo/default.nix b/pkgs/development/libraries/libplacebo/default.nix
index ac8552fa9ef4..7d120f604d8d 100644
--- a/pkgs/development/libraries/libplacebo/default.nix
+++ b/pkgs/development/libraries/libplacebo/default.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
   pname = "libplacebo";
   version = "2.72.2";
 
+  patches = [
+    ./glsl-import.patch
+  ];
+
   src = fetchFromGitLab {
     domain = "code.videolan.org";
     owner = "videolan";
diff --git a/pkgs/development/libraries/libplacebo/glsl-import.patch b/pkgs/development/libraries/libplacebo/glsl-import.patch
new file mode 100644
index 000000000000..f2ef362c65b1
--- /dev/null
+++ b/pkgs/development/libraries/libplacebo/glsl-import.patch
@@ -0,0 +1,13 @@
+diff --git a/src/glsl/glslang.cc b/src/glsl/glslang.cc
+index f701acc..c64cbf5 100644
+--- a/src/glsl/glslang.cc
++++ b/src/glsl/glslang.cc
+@@ -26,7 +26,7 @@ extern "C" {
+ 
+ #include <glslang/Include/ResourceLimits.h>
+ #include <glslang/Public/ShaderLang.h>
+-#include <SPIRV/GlslangToSpv.h>
++#include <glslang/SPIRV/GlslangToSpv.h>
+ 
+ #include "glslang.h"
+ 
