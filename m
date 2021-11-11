From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim: normalise version format
Date: Thu, 11 Nov 2021 17:05:31 +0000
Message-ID: <145519.patch.dddedfadc572@nixpkgs.nixlore.dev>
In-Reply-To: <145519@nixpkgs.nixlore.dev>
References: <145519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145519/commits/dddedfadc5720afaec6e8211ee6a4b795d40d4de
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/nim/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
index c4be7c27d85c..7dfde336c624 100644
--- a/pkgs/development/compilers/nim/default.nix
+++ b/pkgs/development/compilers/nim/default.nix
@@ -73,15 +73,14 @@ let
   nimTarget = parsePlatform stdenv.targetPlatform;
 
   bootstrapCompiler = let
-    revision = "561b417c65791cd8356b5f73620914ceff845d10";
   in stdenv.mkDerivation {
     pname = "nim-bootstrap";
-    version = "g${lib.substring 0 7 revision}";
+    version = "unstable-2021-10-07";
 
     src = fetchgit {
       # A Git checkout is much smaller than a GitHub tarball.
       url = "https://github.com/nim-lang/csources_v1.git";
-      rev = revision;
+      revision = "561b417c65791cd8356b5f73620914ceff845d10";
       sha256 = "1c2k681knrha1zmf4abhb32i2wwd3nwflzylnqryxk753swla043";
     };
 
