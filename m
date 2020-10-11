From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bees: drop version and hash from let
Date: Sun, 11 Oct 2020 16:38:59 +0000
Message-ID: <100257.patch.104322f04d31@nixpkgs.nixlore.dev>
In-Reply-To: <100257@nixpkgs.nixlore.dev>
References: <100257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100257/commits/104322f04d311eaed6ee69c2a022abc4a18a4db1
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/bees/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/filesystems/bees/default.nix b/pkgs/tools/filesystems/bees/default.nix
index 889121e5dc4e..82a9742c0717 100644
--- a/pkgs/tools/filesystems/bees/default.nix
+++ b/pkgs/tools/filesystems/bees/default.nix
@@ -2,18 +2,15 @@
 
 let
 
-  version = "0.6.3";
-  sha256 = "sha256-brEjr7lhmKDCIDeLq+XP+ZTxv1RvwoUlszMSEYygxv8=";
-
-  bees = stdenv.mkDerivation {
+  bees = stdenv.mkDerivation rec {
     pname = "bees";
-    inherit version;
+    version = "0.6.3";
 
     src = fetchFromGitHub {
       owner = "Zygo";
       repo = "bees";
       rev = "v${version}";
-      inherit sha256;
+      sha256 = "sha256-brEjr7lhmKDCIDeLq+XP+ZTxv1RvwoUlszMSEYygxv8=";
     };
 
     buildInputs = [
@@ -58,7 +55,7 @@ let
 
 in
 
-runCommand "bees-service-${version}" {
+runCommand "bees-service" {
   inherit bash bees coreutils utillinux;
   btrfsProgs = btrfs-progs; # needs to be a valid shell variable name
 } ''
