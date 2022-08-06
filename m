From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] gpm-ncurses: enable `ncurses` depend
Date: Sat, 06 Aug 2022 15:34:50 +0000
Message-ID: <185426.patch.ae256f786427@nixpkgs.nixlore.dev>
In-Reply-To: <185426@nixpkgs.nixlore.dev>
References: <185426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185426/commits/ae256f7864273a8c9fa4838a49a8bcdc1210d03f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 4d47a0e "gpm: remove ncurses null override "
broke `w3m` in `staging` as:

    $ nix build -f. w3m -L
    ...
    ld: terms.o: in function `do_getch':
    /build/source/terms.c:2174: undefined reference to `Gpm_Wgetch'

It happens because `w3m` uses `gpm-ncurses` which change
did not update to use `withNcurses = true;`. Updating it now.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index caa59b7af1d0..04caf8459c83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23629,7 +23629,7 @@ with pkgs;
     texinfo = buildPackages.texinfo6_7;
   };
 
-  gpm-ncurses = gpm.override { inherit ncurses; };
+  gpm-ncurses = gpm.override { withNcurses = true; };
 
   gpu-switch = callPackage ../os-specific/linux/gpu-switch { };
 
