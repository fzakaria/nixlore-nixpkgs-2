From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lemmy-ui: set meta.platforms to nodejs.meta.platforms
Date: Wed, 14 Jun 2023 09:36:23 +0000
Message-ID: <237716.patch.25eebef99b67@nixpkgs.nixlore.dev>
In-Reply-To: <237716@nixpkgs.nixlore.dev>
References: <237716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237716/commits/25eebef99b67b940f76485cc217ad00688e4e516
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lemmy-ui should run everywhere that nodejs does.
---
 pkgs/servers/web-apps/lemmy/ui.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
index 24e7b87f5c70..6213b246f30f 100644
--- a/pkgs/servers/web-apps/lemmy/ui.nix
+++ b/pkgs/servers/web-apps/lemmy/ui.nix
@@ -75,6 +75,6 @@ mkYarnPackage {
     homepage = "https://join-lemmy.org/";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ happysalada billewanick ];
-    platforms = platforms.linux;
+    inherit (nodejs.meta) platforms;
   };
 }
