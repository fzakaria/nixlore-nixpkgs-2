From: "Bryan Tan" <bryantan@technius.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] antlr4: remove redundant settings
Date: Thu, 15 Sep 2022 08:57:16 +0000
Message-ID: <191299.patch.83b0d09f1c09@nixpkgs.nixlore.dev>
In-Reply-To: <191299@nixpkgs.nixlore.dev>
References: <191299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191299/commits/83b0d09f1c0988883af87a3e469c51d1a6c12444
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove unneeded patch flags
- Move sourceRoot out of postUnpack

This change requires a rebuild.
---
 pkgs/development/tools/parsing/antlr/4.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/development/tools/parsing/antlr/4.nix b/pkgs/development/tools/parsing/antlr/4.nix
index 3dbcda7e18ec..85938153862c 100644
--- a/pkgs/development/tools/parsing/antlr/4.nix
+++ b/pkgs/development/tools/parsing/antlr/4.nix
@@ -14,7 +14,6 @@ let
 
   mkAntlr = {
     version, sourceSha256, jarSha256,
-    extraCppPatchFlags ? [],
     extraCppBuildInputs ? [],
     extraCppCmakeFlags ? []
   }: rec {
@@ -78,18 +77,10 @@ let
         pname = "antlr-runtime-cpp";
         inherit version;
         src = source;
+        sourceRoot = "runtime/Cpp";
 
         outputs = [ "out" "dev" "doc" ];
 
-        postUnpack = ''
-          export sourceRoot=$sourceRoot/runtime/Cpp
-        '';
-
-        patchFlags =
-          if extraCppPatchFlags == []
-          then null
-          else extraCppPatchFlags;
-
         nativeBuildInputs = [ cmake ninja pkg-config ];
         buildInputs =
           lib.optional stdenv.isDarwin CoreFoundation ++
@@ -137,7 +128,6 @@ in {
     version = "4.9.3";
     sourceSha256 = "1af3cfqwk7lq1b5qsh1am0922fyhy7wmlpnrqdnvch3zzza9n1qm";
     jarSha256 = "0dnz2x54kigc58bxnynjhmr5iq49f938vj6p50gdir1xdna41kdg";
-    extraCppPatchFlags = [ "-p3" ];
     extraCppBuildInputs = [ utf8cpp ]
       ++ lib.optional stdenv.isLinux libuuid;
   }).antlr;
