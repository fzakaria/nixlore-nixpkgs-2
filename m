From: "Lily Ballard" <lilyball@apple.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome: check for package exclusions by name for default program modules
Date: Thu, 03 Aug 2023 21:51:41 +0000
Message-ID: <247036.patch.8e1ad9ba9270@nixpkgs.nixlore.dev>
In-Reply-To: <247036@nixpkgs.nixlore.dev>
References: <247036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247036/commits/8e1ad9ba9270df6bb4ea7dddeeb9a3a1b33b75a5
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches how `environment.gnome.excludePackages` works elsewhere,
and prevents evaluation from failing when an excluded package is not
available (e.g. by having a blocklisted license).
---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 5d950f7d7fc5..93e39acb21ad 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -59,7 +59,7 @@ let
     enableGnomePanel = true;
   } ++ cfg.flashback.customSessions;
 
-  notExcluded = pkg: mkDefault (!(lib.elem pkg config.environment.gnome.excludePackages));
+  notExcluded = pkg: mkDefault (!(lib.elem (lib.getName pkg) (map lib.getName config.environment.gnome.excludePackages)));
 
 in
 
