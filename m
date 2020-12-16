From: "Lucas Hoffmann" <lucc@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nvimpager: fixup: move pandoc to nativeBuildInputs
Date: Wed, 16 Dec 2020 20:00:49 +0000
Message-ID: <107057.patch.9736e28d64e9@nixpkgs.nixlore.dev>
In-Reply-To: <107057@nixpkgs.nixlore.dev>
References: <107057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107057/commits/9736e28d64e96fa465cca9c449db170605c7ff1d
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nvimpager/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
index cc586e7ca4e5..7c7ff7534b84 100644
--- a/pkgs/tools/misc/nvimpager/default.nix
+++ b/pkgs/tools/misc/nvimpager/default.nix
@@ -17,8 +17,8 @@ pkgs.stdenv.mkDerivation rec {
     ncurses # for tput
     neovim
     procps # for nvim_get_proc() which uses ps(1)
-    pandoc
   ];
+  nativeBuildInputs = [ pkgs.pandoc ];
 
   makeFlags = [ "PREFIX=$(out)" ];
   buildFlags = [ "nvimpager.configured" ];
