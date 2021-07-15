From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libconfig: fix static build
Date: Thu, 15 Jul 2021 12:28:17 +0000
Message-ID: <130267.patch.9ad40cc7a3dd@nixpkgs.nixlore.dev>
In-Reply-To: <130267@nixpkgs.nixlore.dev>
References: <130267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130267/commits/9ad40cc7a3dda553bfda59f37897cb6ebdcf2026
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the examples are linked dynamically which (obviously) fails if the lib
has been built statically
---
 pkgs/development/libraries/libconfig/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libconfig/default.nix b/pkgs/development/libraries/libconfig/default.nix
index 10d688d89b6c..eeec5d0bc8f8 100644
--- a/pkgs/development/libraries/libconfig/default.nix
+++ b/pkgs/development/libraries/libconfig/default.nix
@@ -11,7 +11,9 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  configureFlags = lib.optional stdenv.targetPlatform.isWindows "--disable-examples";
+  configureFlags = lib.optional
+    (stdenv.targetPlatform.isWindows || stdenv.hostPlatform.isStatic)
+    "--disable-examples";
 
   meta = with lib; {
     homepage = "http://www.hyperrealm.com/libconfig";
