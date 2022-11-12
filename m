From: "BrinkOfBailout" <brinkofbailout@i2pmail.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] Created wrapper binary for easy execution
Date: Sat, 12 Nov 2022 21:28:51 +0000
Message-ID: <200941.patch.a9cf7b1f57b1@nixpkgs.nixlore.dev>
In-Reply-To: <200941@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941/commits/a9cf7b1f57b197efced4e76d9eb6838e48d2b6e0
X-GitHub-Login: brinkofbailout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/keyoxide-web/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/keyoxide-web/default.nix b/pkgs/servers/web-apps/keyoxide-web/default.nix
index bb82b395f4c6..6a63b87f6b98 100644
--- a/pkgs/servers/web-apps/keyoxide-web/default.nix
+++ b/pkgs/servers/web-apps/keyoxide-web/default.nix
@@ -1,9 +1,9 @@
 { stdenv
 , lib
 , nodejs-16_x
-, fetchgitLocal
 , fetchYarnDeps
 , mkYarnPackage
+, makeWrapper
 }:
 let
   nodejs = nodejs-16_x;
@@ -41,6 +41,7 @@ in
     # Must copy across node_modules in order to make jsdom available.
     # Can remove this once ncc can handle jsdom appropriately.
     # https://github.com/jsdom/jsdom/issues/2508
+    nativeBuildInputs = [ makeWrapper ];
     installPhase = ''
       mkdir $out
       cp -r package.json $out
@@ -49,6 +50,7 @@ in
       cp -r views $out
       cp -r static $out
       cp -r node_modules $out
+      makeWrapper $nodejs/bin/node $out/bin/keyoxide-web --chdir $out --add-flags "--experimental-fetch ./dist"
     '';
 
     doDist = false;
