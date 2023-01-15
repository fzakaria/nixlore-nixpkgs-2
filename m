From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libglvnd: broaden platforms
Date: Sun, 15 Jan 2023 21:31:51 +0000
Message-ID: <210991.patch.0a282ffc461b@nixpkgs.nixlore.dev>
In-Reply-To: <210991@nixpkgs.nixlore.dev>
References: <210991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210991/commits/0a282ffc461b0ed97f3f1f1675ae959eb0edec26
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested building for FreeBSD and NetBSD.

(cherry picked from commit 2601c03565a40867b2d234421b416b23ff4aca13)
---
 pkgs/development/libraries/libglvnd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libglvnd/default.nix b/pkgs/development/libraries/libglvnd/default.nix
index 46a3d9e40308..bf43bb1b50e4 100644
--- a/pkgs/development/libraries/libglvnd/default.nix
+++ b/pkgs/development/libraries/libglvnd/default.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     # https://gitlab.freedesktop.org/glvnd/libglvnd#libglvnd:
     changelog = "https://gitlab.freedesktop.org/glvnd/libglvnd/-/tags/v${version}";
     license = with licenses; [ mit bsd1 bsd3 gpl3Only asl20 ];
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ primeos ];
   };
 }
