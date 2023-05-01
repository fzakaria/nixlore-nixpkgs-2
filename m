From: "Dan Callaghan" <djc@djc.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] skia: propagate library dependencies
Date: Mon, 01 May 2023 12:42:41 +0000
Message-ID: <229279.patch.129ee184094f@nixpkgs.nixlore.dev>
In-Reply-To: <229279@nixpkgs.nixlore.dev>
References: <229279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229279/commits/129ee184094f5c7770b1a0dfadb11bf9d970b4e1
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The consumer of libskia.a will need to dynamically link all these
dependencies.
---
 pkgs/development/libraries/skia/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/skia/generic.nix b/pkgs/development/libraries/skia/generic.nix
index 0a43d1cf4b8c..352cc1de2d34 100644
--- a/pkgs/development/libraries/skia/generic.nix
+++ b/pkgs/development/libraries/skia/generic.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
     ninja
   ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
     expat
     fontconfig
     harfbuzzFull
