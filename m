From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] keeperrl: cleanup expression
Date: Tue, 08 Aug 2023 17:47:22 +0000
Message-ID: <247977.patch.da004a1225fb@nixpkgs.nixlore.dev>
In-Reply-To: <247977@nixpkgs.nixlore.dev>
References: <247977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247977/commits/da004a1225fbfe35bf0c943b667eb3e482b8f989
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/keeperrl/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
index 07e0008f878c..c66ffdee920d 100644
--- a/pkgs/games/keeperrl/default.nix
+++ b/pkgs/games/keeperrl/default.nix
@@ -17,7 +17,7 @@ let
   pname = "keeperrl";
   version = "alpha34";
 
-  free-src = fetchFromGitHub {
+  free_src = fetchFromGitHub {
     owner = "miki151";
     repo = pname;
     rev = version;
@@ -45,12 +45,9 @@ in
 stdenv.mkDerivation {
   inherit pname version;
 
-  srcs = [ free-src ] ++ lib.optional unfree_assets assets;
+  srcs = [ free_src ] ++ lib.optional unfree_assets assets;
 
-  sourceRoot = free-src.name;
-
-  inherit free-src;
-  assets = if unfree_assets then assets else null;
+  sourceRoot = free_src.name;
 
   postUnpack = lib.optionalString unfree_assets ''
     mv data $sourceRoot
