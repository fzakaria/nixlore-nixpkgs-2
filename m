From: "mrtuxa" <mrtuxa@leipzig.freifunk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Fixed some bugs, i guess
Date: Mon, 30 Jan 2023 15:47:59 +0000
Message-ID: <213598.patch.64c8fe832530@nixpkgs.nixlore.dev>
In-Reply-To: <213598@nixpkgs.nixlore.dev>
References: <213598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213598/commits/64c8fe832530bbefd2210efc64595de646855251
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/concord/default.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
index bf68f3f80057..4661afc6ea40 100644
--- a/pkgs/development/libraries/concord/default.nix
+++ b/pkgs/development/libraries/concord/default.nix
@@ -1,8 +1,4 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, curl
-}:
+{ stdenv, lib, fetchFromGitHub, curl }:
 
 stdenv.mkDerivation rec {
   pname = "concord";
@@ -12,16 +8,13 @@ stdenv.mkDerivation rec {
     owner = "Cogmasters";
     repo = "concord";
     rev = "v${version}";
-    hash = "sha256-+nuVyqA/V/J6DWAeIs9Pv90ry3px1gJsF460qvfSEH8="; # Fill this in based on the fetch error
+    hash =
+      "sha256-+nuVyqA/V/J6DWAeIs9Pv90ry3px1gJsF460qvfSEH8=";
   };
 
-  buildInputs = [
-    curl
-  ];
+  buildInputs = [ curl ];
 
-  installFlags = [
-  	"PREFIX=${"out"}"
-  ];
+  installFlags = [ "PREFIX=${"out"}" ];
 
   meta = with lib; {
     description = "A Discord API wrapper library made in C";
