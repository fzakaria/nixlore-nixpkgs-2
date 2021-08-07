From: "hdhog" <hdhog@hdhog.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] some fixes
Date: Sat, 07 Aug 2021 12:11:34 +0000
Message-ID: <133012.patch.4fb05dce81f9@nixpkgs.nixlore.dev>
In-Reply-To: <133012@nixpkgs.nixlore.dev>
References: <133012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133012/commits/4fb05dce81f9bd1157cebd1724c5d2fcff5ec2d7
X-GitHub-Login: hdhog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove unused imports
- formatting
- remove defaults options
- enable checks
---
 pkgs/tools/system/battop/default.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/system/battop/default.nix b/pkgs/tools/system/battop/default.nix
index a8ff04c7e93e..f2ded0829ab3 100644
--- a/pkgs/tools/system/battop/default.nix
+++ b/pkgs/tools/system/battop/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform, installShellFiles }:
+{ lib, fetchFromGitHub, rustPlatform }:
+
 rustPlatform.buildRustPackage rec {
   pname = "battop";
   version = "0.2.4";
@@ -15,17 +16,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "0ipmnrn6lmf6rqzsqmaxzy9lblrxyrxzkji968356nxxmwzfbfvh";
 
-  doCheck = false;
-
   meta = with lib; {
-    description = ''
-      battop is an interactive viewer, similar to top,
-      htop and other *top utilities, but about
-      the batteries installed in your notebook.'';
+    description = "battop is an interactive viewer, similar to top, htop and other *top utilities, but about the batteries installed in your notebook.";
     homepage = "https://github.com/svartalf/rust-battop";
     license = licenses.asl20;
     maintainers = with maintainers; [ hdhog ];
-    platforms = platforms.unix;
-    mainProgram = "battop";
   };
 }
