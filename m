From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lincity: mark broken on darwin
Date: Tue, 24 May 2022 22:46:23 +0000
Message-ID: <174337.patch.c17811628972@nixpkgs.nixlore.dev>
In-Reply-To: <174337@nixpkgs.nixlore.dev>
References: <174337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174337/commits/c17811628972327357e717988c85aeff0a1e95de
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lincity/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/lincity/default.nix b/pkgs/games/lincity/default.nix
index 397ca0cfe8ef..057f78f26ded 100644
--- a/pkgs/games/lincity/default.nix
+++ b/pkgs/games/lincity/default.nix
@@ -29,5 +29,8 @@ stdenv.mkDerivation rec {
     description = "City simulation game";
     license = licenses.gpl2Plus;
     homepage = "https://sourceforge.net/projects/lincity";
+    maintainers = with maintainers; [ ];
+    # ../lcintl.h:14:10: fatal error: 'libintl.h' file not found
+    broken = stdenv.isDarwin;
   };
 }
