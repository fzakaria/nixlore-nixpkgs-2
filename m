From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/41] koreader/default.nix: prefer rev if both tag and rev present
Date: Mon, 20 Jun 2022 12:25:37 +0000
Message-ID: <178320.patch.050e6beb6fcd@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/050e6beb6fcda3603a423e90020f63984fdab023
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index b28c251f77dd..bb86777b4131 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -43,7 +43,7 @@ let
         then fetchgit {
           inherit (attrs) url hash;
           leaveDotGit = true;
-          rev = attrs.tag or attrs.rev;
+          rev = attrs.rev or attrs.tag;
         }
         else fetchurl {
           inherit (attrs) url hash;
