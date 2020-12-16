From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nvimpager: fixup: make all dependencies overridable
Date: Wed, 16 Dec 2020 20:00:52 +0000
Message-ID: <107057.patch.976a7904454c@nixpkgs.nixlore.dev>
In-Reply-To: <107057@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057/commits/976a7904454c2abac0ae4aca28067c337c88aff7
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nvimpager/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
index 5dac7c41edef..2c10c9fbfbb5 100644
--- a/pkgs/tools/misc/nvimpager/default.nix
+++ b/pkgs/tools/misc/nvimpager/default.nix
@@ -1,8 +1,10 @@
 { fetchFromGitHub
-, pkgs
+, stdenv
+, ncurses, neovim, procps
+, pandoc, lua51Packages, util-linux
 }:
 
-pkgs.stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "nvimpager";
   version = "0.9";
 
@@ -13,25 +15,24 @@ pkgs.stdenv.mkDerivation rec {
     sha256 = "1xy5387szfw0bp8dr7d4z33wd4xva7q219rvz8gc0vvv1vsy73va";
   };
 
-  buildInputs = with pkgs; [
+  buildInputs = [
     ncurses # for tput
-    neovim
     procps # for nvim_get_proc() which uses ps(1)
   ];
-  nativeBuildInputs = [ pkgs.pandoc ];
+  nativeBuildInputs = [ pandoc ];
 
   makeFlags = [ "PREFIX=$(out)" ];
   buildFlags = [ "nvimpager.configured" ];
   preBuild = ''
     patchShebangs nvimpager
-    substituteInPlace nvimpager --replace ':-nvim' ':-${pkgs.neovim}/bin/nvim'
+    substituteInPlace nvimpager --replace ':-nvim' ':-${neovim}/bin/nvim'
     '';
 
   doCheck = true;
-  checkInputs = with pkgs; [ lua51Packages.busted util-linux ];
+  checkInputs = [ lua51Packages.busted util-linux neovim ];
   checkPhase = ''script -c "busted --lpath './?.lua' test"'';
 
-  meta = with pkgs.stdenv.lib; {
+  meta = with stdenv.lib; {
     description = "Use neovim as pager";
     longDescription = ''
       Use neovim as a pager to view manpages, diffs, etc with nvim's syntax
@@ -41,6 +42,6 @@ pkgs.stdenv.mkDerivation rec {
     homepage = "https://github.com/lucc/nvimpager";
     license = licenses.bsd2;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ lucc ];
+    maintainers = [ maintainers.lucc ];
   };
 }
