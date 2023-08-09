From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cataclysm-dda: make rardiol common maintainer
Date: Wed, 09 Aug 2023 17:33:21 +0000
Message-ID: <248163.patch.617a9fbb0244@nixpkgs.nixlore.dev>
In-Reply-To: <248163@nixpkgs.nixlore.dev>
References: <248163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248163/commits/617a9fbb02440500348216074cbc846f557e401d
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/common.nix | 2 +-
 pkgs/games/cataclysm-dda/git.nix    | 5 -----
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/common.nix b/pkgs/games/cataclysm-dda/common.nix
index 41579b527105..9f3f9009c902 100644
--- a/pkgs/games/cataclysm-dda/common.nix
+++ b/pkgs/games/cataclysm-dda/common.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation {
     '';
     homepage = "https://cataclysmdda.org/";
     license = licenses.cc-by-sa-30;
-    maintainers = with maintainers; [ mnacamura DeeUnderscore ];
+    maintainers = with maintainers; [ mnacamura DeeUnderscore rardiol ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
index 1a43d265bb6c..6d3e4bfbdd03 100644
--- a/pkgs/games/cataclysm-dda/git.nix
+++ b/pkgs/games/cataclysm-dda/git.nix
@@ -30,11 +30,6 @@ let
     makeFlags = common.makeFlags ++ [
       "VERSION=${version}"
     ];
-
-    meta = common.meta // {
-      maintainers = with lib.maintainers;
-      common.meta.maintainers ++ [ rardiol ];
-    };
   });
 in
 
