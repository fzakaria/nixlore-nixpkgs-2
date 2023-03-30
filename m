From: "Max Ammann" <max@maxammann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tracy: fix build on macos (fixes #223469)
Date: Thu, 30 Mar 2023 01:49:35 +0000
Message-ID: <223835.patch.b6ecc4fec128@nixpkgs.nixlore.dev>
In-Reply-To: <223835@nixpkgs.nixlore.dev>
References: <223835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223835/commits/b6ecc4fec128fbd001ee587eb518a014b977cc95
X-GitHub-Login: maxammann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The UniformTypeIdentifiers is required for apple SDK 11+.
This patch fixes the build on newwer macOS versions.
---
 pkgs/development/tools/tracy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/tracy/default.nix b/pkgs/development/tools/tracy/default.nix
index 00e121adc718..eca65a5c46f8 100644
--- a/pkgs/development/tools/tracy/default.nix
+++ b/pkgs/development/tools/tracy/default.nix
@@ -19,6 +19,7 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [ glfw capstone ]
     ++ lib.optionals stdenv.isDarwin [ Carbon AppKit freetype ]
+    ++ lib.optionals (stdenv.isDarwin && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") [ darwin.apple_sdk.frameworks.UniformTypeIdentifiers ]
     ++ lib.optionals stdenv.isLinux [ gtk3 tbb dbus ];
 
   env.NIX_CFLAGS_COMPILE = toString ([ ]
