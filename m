From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nvimpager: fixup: doCheck can be overriden with `overrideAttrs`
Date: Wed, 16 Dec 2020 20:00:47 +0000
Message-ID: <107057.patch.d5fd144e103e@nixpkgs.nixlore.dev>
In-Reply-To: <107057@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057/commits/d5fd144e103ea8bcf715210e5a94d67638b83bc7
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nvimpager/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
index 775b1d472c5a..89ec5de60372 100644
--- a/pkgs/tools/misc/nvimpager/default.nix
+++ b/pkgs/tools/misc/nvimpager/default.nix
@@ -1,8 +1,5 @@
 { fetchFromGitHub
 , pkgs
-# Defaults to false until I find out how to provide /dev/tty inside the
-# sandbox.
-, doCheck ? false
 }:
 
 pkgs.stdenv.mkDerivation rec {
@@ -31,7 +28,9 @@ pkgs.stdenv.mkDerivation rec {
       --replace ':-nvim' ':-${pkgs.neovim}/bin/nvim'
     '';
 
-  inherit doCheck;
+  # Defaults to false until I find out how to provide /dev/tty inside the
+  # sandbox.
+  doCheck = false;
   checkInputs = with pkgs; [ lua51Packages.busted ];
   checkPhase = "busted --lpath './?.lua' test";
 
