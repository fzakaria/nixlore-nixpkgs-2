From: "Ian McFarlane" <i.mcfarlane2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-validation-layers: add compilation flag for darwin support
Date: Fri, 02 Jun 2023 18:55:07 +0000
Message-ID: <235636.patch.def16587fb17@nixpkgs.nixlore.dev>
In-Reply-To: <235636@nixpkgs.nixlore.dev>
References: <235636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235636/commits/def16587fb1777dbcdb244cd8a0ac8bc3789df3a
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/vulkan-validation-layers/default.nix   | 16 +++++++++-------
 .../robin-hood-hashing.nix                       |  6 +++---
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/vulkan-validation-layers/default.nix b/pkgs/development/tools/vulkan-validation-layers/default.nix
index 5a408913da4f..eb25b42f0e9a 100644
--- a/pkgs/development/tools/vulkan-validation-layers/default.nix
+++ b/pkgs/development/tools/vulkan-validation-layers/default.nix
@@ -18,14 +18,14 @@
 }:
 
 let
-  robin-hood-hashing = callPackage ./robin-hood-hashing.nix {};
+  robin-hood-hashing = callPackage ./robin-hood-hashing.nix { };
 
   # Current VVL version requires a newer spirv-headers than the latest release tag.
   # This should hopefully not be too common and the override should be removed after
   # the next SPIRV headers release.
   # FIXME: if this ever becomes common, figure out a way to pull revisions directly
   # from upstream known-good.json
-  spirv-headers' = spirv-headers.overrideAttrs(_: {
+  spirv-headers' = spirv-headers.overrideAttrs (_: {
     version = "unstable-2023-04-27";
 
     src = fetchFromGitHub {
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
 
   # If we were to use "dev" here instead of headers, the setupHook would be
   # placed in that output instead of "out".
-  outputs = ["out" "headers"];
+  outputs = [ "out" "headers" ];
   outputInclude = "headers";
 
   src = fetchFromGitHub {
@@ -79,7 +79,9 @@ stdenv.mkDerivation rec {
     "-DPKG_CONFIG_EXECUTABLE=${pkg-config}/bin/pkg-config"
     # Hide dev warnings that are useless for packaging
     "-Wno-dev"
-  ];
+  ] ++ (lib.lists.optionals stdenv.isDarwin [
+    "-DCMAKE_CXX_FLAGS=-faligned-allocation"
+  ]);
 
   # Tests require access to vulkan-compatible GPU, which isn't
   # available in Nix sandbox. Fails with VK_ERROR_INCOMPATIBLE_DRIVER.
@@ -96,9 +98,9 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "The official Khronos Vulkan validation layers";
-    homepage    = "https://github.com/KhronosGroup/Vulkan-ValidationLayers";
-    platforms   = platforms.linux;
-    license     = licenses.asl20;
+    homepage = "https://github.com/KhronosGroup/Vulkan-ValidationLayers";
+    platforms = platforms.linux ++ platforms.darwin;
+    license = licenses.asl20;
     maintainers = [ maintainers.ralith ];
   };
 }
diff --git a/pkgs/development/tools/vulkan-validation-layers/robin-hood-hashing.nix b/pkgs/development/tools/vulkan-validation-layers/robin-hood-hashing.nix
index cd08f0231ab2..0f3e918e5fcf 100644
--- a/pkgs/development/tools/vulkan-validation-layers/robin-hood-hashing.nix
+++ b/pkgs/development/tools/vulkan-validation-layers/robin-hood-hashing.nix
@@ -25,9 +25,9 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "A faster, more efficient replacement for std::unordered_map / std::unordered_set";
-    homepage    = "https://github.com/martinus/robin-hood-hashing";
-    platforms   = platforms.linux;
-    license     = licenses.mit;
+    homepage = "https://github.com/martinus/robin-hood-hashing";
+    platforms = platforms.linux ++ platforms.darwin;
+    license = licenses.mit;
     maintainers = [ ];
   };
 }
