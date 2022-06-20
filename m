From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/41] koreader: pass git-tags to fetchgit as ref/tags/${tag}
Date: Mon, 20 Jun 2022 12:25:38 +0000
Message-ID: <178320.patch.e5485620b225@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/e5485620b225939ba431fc45007b8b1dc4422738
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index bb86777b4131..59c71b5e13ca 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -43,7 +43,7 @@ let
         then fetchgit {
           inherit (attrs) url hash;
           leaveDotGit = true;
-          rev = attrs.rev or attrs.tag;
+          rev = attrs.rev or "refs/tags/${attrs.tag}";
         }
         else fetchurl {
           inherit (attrs) url hash;
