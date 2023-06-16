From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mtrace: use makeFlags and standard buildPhase
Date: Fri, 16 Jun 2023 03:25:16 +0000
Message-ID: <238029.patch.8e6e286a3084@nixpkgs.nixlore.dev>
In-Reply-To: <238029@nixpkgs.nixlore.dev>
References: <238029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238029/commits/8e6e286a3084b90c5a814c5a57c7aa2c191579a1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit causes `glibc/mtrace.nix` to use `makeFlags` and the
standard `buildPhase` in order to be more overrideAttrs-friendly.
---
 pkgs/development/libraries/glibc/mtrace.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/glibc/mtrace.nix b/pkgs/development/libraries/glibc/mtrace.nix
index 4dbcb19af2a4..381f54392c4d 100644
--- a/pkgs/development/libraries/glibc/mtrace.nix
+++ b/pkgs/development/libraries/glibc/mtrace.nix
@@ -11,18 +11,26 @@
 glibc.overrideAttrs (oldAttrs: {
   pname = "glibc-mtrace";
 
-  buildPhase = ''
-    runHook preBuild
-
+  preBuild = (oldAttrs.preBuild or "") + ''
     mkdir malloc
-    make -C ../glibc-${glibc.minorRelease}/malloc objdir=`pwd` `pwd`/malloc/mtrace;
-
-    runHook postBuild
   '';
 
+  makeFlags = (oldAttrs.makeFlags or []) ++ [
+    "-C" "../glibc-${glibc.minorRelease}/malloc"
+    "objdir=$$NIX_BUILD_TOP/build"
+    "$NIX_BUILD_TOP/build/malloc/mtrace"
+  ];
+
+  # deliberately do not run glibc's preInstall/postInstall, but run
+  # any which might be appended by overlays
+  preInstall = "";
+  postInstall = "";
+
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
     mv malloc/mtrace $out/bin/
+    runHook postInstall
   '';
 
   # Perl checked during configure
