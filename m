From: =?utf-8?q?Moritz_B=C3=B6hme?= <mail@moritzboeh.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fsrx: add gitUpdater
Date: Thu, 09 Jun 2022 18:01:19 +0000
Message-ID: <177065.patch.7678bf7d0452@nixpkgs.nixlore.dev>
In-Reply-To: <177065@nixpkgs.nixlore.dev>
References: <177065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177065/commits/7678bf7d04526fec9481508dd1e5ae478453d0fc
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fsrx/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/fsrx/default.nix b/pkgs/tools/misc/fsrx/default.nix
index 11267a8385b2..151d1eefa560 100644
--- a/pkgs/tools/misc/fsrx/default.nix
+++ b/pkgs/tools/misc/fsrx/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, rustPlatform, testers, fsrx }:
+{ lib, fetchFromGitHub, rustPlatform, gitUpdater, testers, fsrx }:
 
 rustPlatform.buildRustPackage rec {
   pname = "fsrx";
@@ -13,8 +13,14 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-5h+ou9FLCG/WWMEQPsCTa1q+PovxUJs+6lzQ0L2bKIs=";
 
-  passthru.tests.version = testers.testVersion {
+  passthru = {
+    updateScript = gitUpdater {
+      inherit pname version;
+      rev-prefix = "v";
+    };
+    tests.version = testers.testVersion {
       package = fsrx;
+    };
   };
 
   meta = with lib; {
