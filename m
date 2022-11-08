From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arangodb: reorder preConfigure after postPatch
Date: Tue, 08 Nov 2022 14:53:54 +0000
Message-ID: <200210.patch.ccc4875b09fd@nixpkgs.nixlore.dev>
In-Reply-To: <200210@nixpkgs.nixlore.dev>
References: <200210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200210/commits/ccc4875b09fddc49c81a63d1e577727339fe62bf
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/arangodb/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index 075ba6663586..9b2ac7a5567f 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -50,10 +50,6 @@ gcc10Stdenv.mkDerivation rec {
   dontFixCmake = true;
   NIX_CFLAGS_COMPILE = "-Wno-error";
 
-  preConfigure = ''
-    patchShebangs utils
-  '';
-
   postPatch = ''
     sed -ie 's!/bin/echo!echo!' 3rdParty/V8/gypfiles/*.gypi
 
@@ -62,6 +58,10 @@ gcc10Stdenv.mkDerivation rec {
     substituteInPlace js/server/server.js --replace "require('@arangodb').checkAvailableVersions();" ""
   '';
 
+  preConfigure = ''
+    patchShebangs utils
+  '';
+
   cmakeFlags = [
     "-DUSE_MAINTAINER_MODE=OFF"
     "-DUSE_GOOGLE_TESTS=OFF"
