From: "Max Ammann" <max@maxammann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tracy: Fix compilation for 0.9.1
Date: Thu, 30 Mar 2023 01:49:38 +0000
Message-ID: <223835.patch.b508af56273c@nixpkgs.nixlore.dev>
In-Reply-To: <223835@nixpkgs.nixlore.dev>
References: <223835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223835/commits/b508af56273c5e9fd97bd2849804e2abe1edc649
X-GitHub-Login: maxammann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Compile the profiler with LEGACY=1 to link against GLFW and use X11
- Remove the gtk3 dependency and add freetype2, dbus, and hicolor-icon-theme
---
 pkgs/development/tools/tracy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/tracy/default.nix b/pkgs/development/tools/tracy/default.nix
index bca3a9ceb1d4..a380b9fbd791 100644
--- a/pkgs/development/tools/tracy/default.nix
+++ b/pkgs/development/tools/tracy/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, darwin, fetchFromGitHub
-, tbb, gtk3, glfw, pkg-config, freetype, Carbon, AppKit, capstone, dbus
+, tbb, glfw, pkg-config, freetype, Carbon, AppKit, capstone, dbus, hicolor-icon-theme
 }:
 
 let
@@ -23,7 +23,7 @@ in stdenv.mkDerivation rec {
   buildInputs = [ glfw capstone ]
     ++ lib.optionals stdenv.isDarwin [ Carbon AppKit freetype ]
     ++ lib.optionals (stdenv.isDarwin && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") [ darwin.apple_sdk.frameworks.UniformTypeIdentifiers ]
-    ++ lib.optionals stdenv.isLinux [ gtk3 tbb dbus ];
+    ++ lib.optionals stdenv.isLinux [ tbb dbus hicolor-icon-theme freetype ];
 
   env.NIX_CFLAGS_COMPILE = toString ([ ]
     # Apple's compiler finds a format string security error on
@@ -36,7 +36,7 @@ in stdenv.mkDerivation rec {
   NIX_CFLAGS_LINK = lib.optional disableLTO "-fno-lto";
 
   buildPhase = ''
-    make -j $NIX_BUILD_CORES -C profiler/build/unix release
+    make -j $NIX_BUILD_CORES -C profiler/build/unix release LEGACY=1
     make -j $NIX_BUILD_CORES -C import-chrome/build/unix/ release
     make -j $NIX_BUILD_CORES -C capture/build/unix/ release
     make -j $NIX_BUILD_CORES -C update/build/unix/ release
