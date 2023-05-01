From: "Dan Callaghan" <djc@djc.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] skia: don't install third-party libs
Date: Mon, 01 May 2023 12:42:36 +0000
Message-ID: <229279.patch.229367933659@nixpkgs.nixlore.dev>
In-Reply-To: <229279@nixpkgs.nixlore.dev>
References: <229279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229279/commits/22936793365902a07d173efb594b24d39852b0fc
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libskia.a already links in all the other third-party code, no need to
also install their .a files.
---
 pkgs/development/libraries/skia/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/skia/generic.nix b/pkgs/development/libraries/skia/generic.nix
index 3052ffbb1245..2c7aa41b72a5 100644
--- a/pkgs/development/libraries/skia/generic.nix
+++ b/pkgs/development/libraries/skia/generic.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation {
     mkdir -p $out
     cp -r --parents -t $out/ \
       include \
-      out/Release/*.a
+      out/Release/libskia.a
     runHook postInstall
   '';
 
