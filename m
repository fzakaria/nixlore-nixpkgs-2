From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] go: prePatch -> postPatch
Date: Sun, 07 Aug 2022 21:57:16 +0000
Message-ID: <185604.patch.ea3124fcd4dd@nixpkgs.nixlore.dev>
In-Reply-To: <185604@nixpkgs.nixlore.dev>
References: <185604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185604/commits/ea3124fcd4ddcd5f81ec0cbb94e2660cd095b390
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- also drop previous postPatch
---
 pkgs/development/compilers/go/1.18.nix | 6 +-----
 pkgs/development/compilers/go/1.19.nix | 6 +-----
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
index c026fb72fc40..9c95500c1917 100644
--- a/pkgs/development/compilers/go/1.18.nix
+++ b/pkgs/development/compilers/go/1.18.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "all" ];
 
-  prePatch = ''
+  postPatch = ''
     patchShebangs ./ # replace /bin/bash
 
     # Patch the mimetype database location which is missing on NixOS.
@@ -93,10 +93,6 @@ stdenv.mkDerivation rec {
     ./go_no_vendor_checks-1.16.patch
   ];
 
-  postPatch = ''
-    find . -name '*.orig' -exec rm {} ';'
-  '';
-
   GOOS = stdenv.targetPlatform.parsed.kernel.name;
   GOARCH = goarch stdenv.targetPlatform;
   # GOHOSTOS/GOHOSTARCH must match the building system, not the host system.
diff --git a/pkgs/development/compilers/go/1.19.nix b/pkgs/development/compilers/go/1.19.nix
index 03487be23c80..5248ef05826e 100644
--- a/pkgs/development/compilers/go/1.19.nix
+++ b/pkgs/development/compilers/go/1.19.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "all" ];
 
-  prePatch = ''
+  postPatch = ''
     patchShebangs ./ # replace /bin/bash
 
     # Patch the mimetype database location which is missing on NixOS.
@@ -93,10 +93,6 @@ stdenv.mkDerivation rec {
     ./go_no_vendor_checks-1.16.patch
   ];
 
-  postPatch = ''
-    find . -name '*.orig' -exec rm {} ';'
-  '';
-
   GOOS = stdenv.targetPlatform.parsed.kernel.name;
   GOARCH = goarch stdenv.targetPlatform;
   # GOHOSTOS/GOHOSTARCH must match the building system, not the host system.
