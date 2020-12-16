From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nvimpager: fixup: run the tests in a pseudo tty
Date: Wed, 16 Dec 2020 20:00:51 +0000
Message-ID: <107057.patch.22a2a57dcf54@nixpkgs.nixlore.dev>
In-Reply-To: <107057@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057/commits/22a2a57dcf54f3cf18cc01bc12cd5959af974343
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nvimpager/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
index 7c7ff7534b84..5dac7c41edef 100644
--- a/pkgs/tools/misc/nvimpager/default.nix
+++ b/pkgs/tools/misc/nvimpager/default.nix
@@ -27,11 +27,9 @@ pkgs.stdenv.mkDerivation rec {
     substituteInPlace nvimpager --replace ':-nvim' ':-${pkgs.neovim}/bin/nvim'
     '';
 
-  # Defaults to false until I find out how to provide /dev/tty inside the
-  # sandbox.
-  doCheck = false;
-  checkInputs = with pkgs; [ lua51Packages.busted ];
-  checkPhase = "busted --lpath './?.lua' test";
+  doCheck = true;
+  checkInputs = with pkgs; [ lua51Packages.busted util-linux ];
+  checkPhase = ''script -c "busted --lpath './?.lua' test"'';
 
   meta = with pkgs.stdenv.lib; {
     description = "Use neovim as pager";
