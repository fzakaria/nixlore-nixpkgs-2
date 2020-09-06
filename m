From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "texinfo: revert to version 6.5 on Darwin"
Date: Sun, 06 Sep 2020 14:09:13 +0000
Message-ID: <97289.patch.f75fd43a1d82@nixpkgs.nixlore.dev>
In-Reply-To: <97289@nixpkgs.nixlore.dev>
References: <97289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97289/commits/f75fd43a1d8243cf54f55dd8cd430f03068507c7
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b23940e51467515d96c226b292d13aa21cf8ae71.
---
 pkgs/development/tools/misc/texinfo/6.5.nix | 4 ----
 pkgs/top-level/all-packages.nix             | 4 +---
 2 files changed, 1 insertion(+), 7 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/texinfo/6.5.nix

diff --git a/pkgs/development/tools/misc/texinfo/6.5.nix b/pkgs/development/tools/misc/texinfo/6.5.nix
deleted file mode 100644
index 34596f306581..000000000000
--- a/pkgs/development/tools/misc/texinfo/6.5.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-import ./common.nix {
-  version = "6.5";
-  sha256 = "0qjzvbvnv9003xdrcpi3jp7y68j4hq2ciw9frh2hghh698zlnxvp";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8de40a13e73..2206f1a765f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11555,10 +11555,8 @@ in
   texinfo413 = callPackage ../development/tools/misc/texinfo/4.13a.nix { };
   texinfo4 = texinfo413;
   texinfo5 = callPackage ../development/tools/misc/texinfo/5.2.nix { };
-  texinfo6_5 = callPackage ../development/tools/misc/texinfo/6.5.nix { };
   texinfo6 = callPackage ../development/tools/misc/texinfo/6.7.nix { };
-  # Temporarily use older version on Darwin until it works.
-  texinfo = if stdenv.isDarwin then texinfo6_5 else texinfo6;
+  texinfo = texinfo6;
   texinfoInteractive = appendToName "interactive" (
     texinfo.override { interactive = true; }
   );
