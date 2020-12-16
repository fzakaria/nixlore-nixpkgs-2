From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nvimpager: fixup: use patchShebangs instead of substituteInPlace
Date: Wed, 16 Dec 2020 20:00:48 +0000
Message-ID: <107057.patch.1adc24f3380e@nixpkgs.nixlore.dev>
In-Reply-To: <107057@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057/commits/1adc24f3380e998a02b27d5de4a1cbb06da159fd
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nvimpager/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
index 89ec5de60372..cc586e7ca4e5 100644
--- a/pkgs/tools/misc/nvimpager/default.nix
+++ b/pkgs/tools/misc/nvimpager/default.nix
@@ -23,9 +23,8 @@ pkgs.stdenv.mkDerivation rec {
   makeFlags = [ "PREFIX=$(out)" ];
   buildFlags = [ "nvimpager.configured" ];
   preBuild = ''
-    substituteInPlace nvimpager \
-      --replace '/usr/bin/env bash' '${pkgs.bash}/bin/bash' \
-      --replace ':-nvim' ':-${pkgs.neovim}/bin/nvim'
+    patchShebangs nvimpager
+    substituteInPlace nvimpager --replace ':-nvim' ':-${pkgs.neovim}/bin/nvim'
     '';
 
   # Defaults to false until I find out how to provide /dev/tty inside the
