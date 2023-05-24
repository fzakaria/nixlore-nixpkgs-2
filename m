From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wasmedge: add version test
Date: Wed, 24 May 2023 03:10:55 +0000
Message-ID: <233724.patch.0676d92be8c6@nixpkgs.nixlore.dev>
In-Reply-To: <233724@nixpkgs.nixlore.dev>
References: <233724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233724/commits/0676d92be8c68fcb99059b0e8f5a8ac68f4223f6
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wasmedge/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/wasmedge/default.nix b/pkgs/development/tools/wasmedge/default.nix
index d4f766237fca..0c0e22bf1c79 100644
--- a/pkgs/development/tools/wasmedge/default.nix
+++ b/pkgs/development/tools/wasmedge/default.nix
@@ -7,19 +7,20 @@
 , libxml2
 , libffi
 , Foundation
+, testers
 }:
 
 let
   stdenv = llvmPackages.stdenv;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wasmedge";
   version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "WasmEdge";
     repo = "WasmEdge";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "sha256-pBaa90jvR4tLgVOBZEJOEUY2+VnBmdSN5kkJMB8wdUA=";
   };
 
@@ -49,6 +50,12 @@ stdenv.mkDerivation rec {
     echo -n $version > VERSION
   '';
 
+  passthru.tests = {
+    version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   meta = with lib; {
     homepage = "https://wasmedge.org/";
     license = with licenses; [ asl20 ];
@@ -57,4 +64,4 @@ stdenv.mkDerivation rec {
     # error: no member named 'utimensat' in the global namespace
     broken = stdenv.isDarwin && stdenv.isx86_64;
   };
-}
+})
