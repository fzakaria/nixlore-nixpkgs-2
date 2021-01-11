From: "zeripath" <art27@cantab.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea: add sqlite_unlock_notify build tag
Date: Mon, 11 Jan 2021 18:12:22 +0000
Message-ID: <109037.patch.0e0900cba509@nixpkgs.nixlore.dev>
In-Reply-To: <109037@nixpkgs.nixlore.dev>
References: <109037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109037/commits/0e0900cba509da351dbc3eb9ca9757154803d7f8
X-GitHub-Login: zeripath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #109004

When building Gitea with sqlite support the sqlite_unlock_notify tag must also be added otherwise there will be frequent error reports of database is locked.
---
 pkgs/applications/version-management/gitea/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
index ffbeb050956d..528e7c3dd995 100644
--- a/pkgs/applications/version-management/gitea/default.nix
+++ b/pkgs/applications/version-management/gitea/default.nix
@@ -37,7 +37,7 @@ buildGoPackage rec {
 
   preBuild = let
     tags = optional pamSupport "pam"
-        ++ optional sqliteSupport "sqlite";
+        ++ optional sqliteSupport "sqlite sqlite_unlock_notify";
     tagsString = concatStringsSep " " tags;
   in ''
     export buildFlagsArray=(
