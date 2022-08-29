From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nghttp2: use curlFull with the checks enabled for passthru.tests
Date: Mon, 29 Aug 2022 10:21:31 +0000
Message-ID: <188798.patch.d1e66ffc6e1b@nixpkgs.nixlore.dev>
In-Reply-To: <188798@nixpkgs.nixlore.dev>
References: <188798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188798/commits/d1e66ffc6e1bc5c9ff3b27153c2a11b79fb719b7
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nghttp2/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
index ca8cb6418190..069a49fc7be0 100644
--- a/pkgs/development/libraries/nghttp2/default.nix
+++ b/pkgs/development/libraries/nghttp2/default.nix
@@ -17,7 +17,7 @@
 , enableTests ? stdenv.hostPlatform.isGnu, cunit, tzdata
 
 # downstream dependencies, for testing
-, curl
+, curlFull
 , libsoup
 }:
 
@@ -81,7 +81,8 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.tests = {
-    inherit curl libsoup;
+    inherit libsoup;
+    curl = curlFull.tests.withCheck;
   };
 
   meta = with lib; {
