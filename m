From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discrete-scroll: cleanup
Date: Wed, 27 Jan 2021 16:22:11 +0000
Message-ID: <110948.patch.c2509adac4dd@nixpkgs.nixlore.dev>
In-Reply-To: <110948@nixpkgs.nixlore.dev>
References: <110948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110948/commits/c2509adac4dd95ac4f2547feeac29b98afde30bb
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/discrete-scroll/default.nix            | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/darwin/discrete-scroll/default.nix b/pkgs/os-specific/darwin/discrete-scroll/default.nix
index f38bf8d81322..ae96318bec95 100644
--- a/pkgs/os-specific/darwin/discrete-scroll/default.nix
+++ b/pkgs/os-specific/darwin/discrete-scroll/default.nix
@@ -1,8 +1,7 @@
-{ stdenv, lib, fetchFromGitHub, Cocoa }:
+{ stdenv, fetchFromGitHub, Cocoa }:
 
-## after launching for the first time, grant access for parent application (e.g. Terminal.app)
-## from 'system preferences >> security & privacy >> accessibility'
-## and then launch again
+## After launching for the first time, grant access for parent application (e.g. Terminal.app)
+## from "system preferences >> security & privacy >> accessibility" and then launch again.
 
 stdenv.mkDerivation rec {
   pname = "discrete-scroll";
@@ -22,15 +21,15 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp ./dc $out/bin/discretescroll
+    mkdir -p "$out/bin"
+    cp ./dc "$out/bin/discretescroll"
   '';
 
-  meta = with lib; {
+  meta = with stdenv.lib; {
     description = "Fix for OS X's scroll wheel problem";
     homepage = "https://github.com/emreyolcu/discrete-scroll";
     platforms = platforms.darwin;
     license = licenses.mit;
-    maintainers = with lib.maintainers; [ bb2020 ];
+    maintainers = with maintainers; [ bb2020 ];
   };
 }
