From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: try to build it on Darwin
Date: Sat, 17 Dec 2022 00:43:30 +0000
Message-ID: <206468.patch.4db61158cadc@nixpkgs.nixlore.dev>
In-Reply-To: <206468@nixpkgs.nixlore.dev>
References: <206468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206468/commits/4db61158cadc4321a5a2bf3a05a5b0a86ed314d8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calibre/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index 2074addb1b21..198f2cc81294 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -197,6 +197,6 @@ stdenv.mkDerivation rec {
     '';
     license = with licenses; if unrarSupport then unfreeRedistributable else gpl3Plus;
     maintainers = with maintainers; [ pSub AndersonTorres ];
-    platforms = platforms.linux;
+    platforms = platforms.darwin ++ platforms.linux;
   };
 }
