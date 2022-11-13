From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/78] flutter: Remove prebuilt dependencies from the wrapper
Date: Sun, 13 Nov 2022 13:25:42 +0000
Message-ID: <201027.patch.aa9079c678a7@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/aa9079c678a76354c829d4821e35776db67084ba
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are no longer needed now that the artifacts are patched.
---
 pkgs/development/compilers/flutter/wrapper.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index b9341bdb1b16..270eb2cd175a 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -58,15 +58,6 @@ let
   # They must be manually included.
   appStaticBuildDeps = lib.optionals supportsLinuxDesktop [ libX11 xorgproto zlib ];
 
-  # Some runtime components are prebuilt, and do not know where to find their dependencies.
-  # Ideally, these prebuilt components would be patched by the SDK derivation, but this
-  # is tricky as they are tyically downloaded from Google on-demand.
-  # Building the Engine manually should solve this issue: https://github.com/NixOS/nixpkgs/issues/201574
-  appPrebuiltDeps = lib.optionals supportsLinuxDesktop [
-    # flutter_linux_gtk.so
-    libepoxy
-  ];
-
   # Tools used by the Flutter SDK to compile applications.
   buildTools = lib.optionals supportsLinuxDesktop [
     pkg-config
