From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] tests.cc-wrapper: filter out *MultiStdenv when not on and not building for linux and x86_64
Date: Thu, 07 Sep 2023 00:49:44 +0000
Message-ID: <253752.patch.686516e0bce7@nixpkgs.nixlore.dev>
In-Reply-To: <253752@nixpkgs.nixlore.dev>
References: <253752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253752/commits/686516e0bce756185b9709e51be1fd810c40565a
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they're only supported on x86_64-linux
---
 pkgs/test/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 77531d4e6a38..8bc9a7844ff5 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -19,11 +19,16 @@ with pkgs;
     in
       recurseIntoAttrs tests;
     gccTests = let
-      pkgSets = lib.pipe (attrNames pkgs) [
+      pkgSets = lib.pipe (attrNames pkgs) ([
         (filter (lib.hasPrefix "gcc"))
         (filter (lib.hasSuffix "Stdenv"))
         (filter (n: n != "gccCrossLibcStdenv"))
-      ];
+      ] ++ lib.optionals (!(
+        (stdenv.buildPlatform.isLinux && stdenv.buildPlatform.isx86_64) &&
+        (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64)
+      )) [
+        (filter (n: !lib.hasSuffix "MultiStdenv" n))
+      ]);
     in lib.genAttrs pkgSets (name: callPackage ./cc-wrapper { stdenv = pkgs.${name}; });
   in recurseIntoAttrs {
     default = callPackage ./cc-wrapper { };
