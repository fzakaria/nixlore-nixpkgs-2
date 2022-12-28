From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.26.2 -> 0.26.5
Date: Wed, 28 Dec 2022 03:36:11 +0000
Message-ID: <194543.c1366342677@nixpkgs.nixlore.dev>
In-Reply-To: <194543@nixpkgs.nixlore.dev>
References: <194543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194543#issuecomment-1366342677
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this builds for me on aarch64-darwin (so using apple_sdk_11_0) with the following additions:
```
diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
index 76241c1926d..2aa5a4b26d2 100644
--- a/pkgs/applications/terminal-emulators/kitty/default.nix
+++ b/pkgs/applications/terminal-emulators/kitty/default.nix
@@ -14,6 +14,7 @@
 , IOKit
 , Kernel
 , OpenGL
+, UniformTypeIdentifiers
 , libcanberra
 , libicns
 , libpng
@@ -51,6 +52,7 @@ buildPythonApplication rec {
     IOKit
     Kernel
     OpenGL
+    UniformTypeIdentifiers
     libpng
     python3
     zlib
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b81d61fd6f6..84e0b11b8b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2353,7 +2353,7 @@ with pkgs;
 
   kitty = callPackage ../applications/terminal-emulators/kitty {
     harfbuzz = harfbuzz.override { withCoreText = stdenv.isDarwin; };
-    inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics Foundation IOKit Kernel OpenGL;
+    inherit (darwin.apple_sdk.frameworks) Cocoa CoreGraphics Foundation IOKit Kernel OpenGL UniformTypeIdentifiers;
   };
 
   kitty-themes  = callPackage ../misc/kitty-themes {};

```
Is it worth adding this, changing `darwin.apple_sdk` to `darwin.apple_sdk_11_0`, and merging, potentially marking broken on x86_64-darwin if necessary (if it doesn't build on x86_64-darwin with the new SDK)?

Relevant issue from upstream acknowledging new SDK is required: https://github.com/kovidgoyal/kitty/issues/5556
