From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/41] run old postInstall, if any, when overriding
Date: Mon, 20 Jun 2022 12:26:07 +0000
Message-ID: <178320.patch.34947fd67340@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/34947fd67340a8acaba98f7474bdb9b7e5317811
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 2b7ff5283d6a..40c55c81f6c2 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -40,7 +40,7 @@ let
           rm -rf $out
           mkdir -p $out
           mv *.rock $out/
-          '';
+          '' + oa.postInstall or "";
       });
 
   luaPackages_lpeg_src_rock    = makeSourceRock "lpeg";
