From: "Lily Ballard" <lilyball@apple.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cinnamon: check for package exclusions by name for themes
Date: Thu, 03 Aug 2023 21:51:42 +0000
Message-ID: <247036.patch.541afcbc9b16@nixpkgs.nixlore.dev>
In-Reply-To: <247036@nixpkgs.nixlore.dev>
References: <247036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247036/commits/541afcbc9b16d4d63391f85d21d920de9f247dba
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches how package exclusions are handled elsewhere.
---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index b3cbe4c324df..ff3594810885 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -12,7 +12,7 @@ let
     extraGSettingsOverrides = cfg.extraGSettingsOverrides;
   };
 
-  notExcluded = pkg: (!(lib.elem pkg config.environment.cinnamon.excludePackages));
+  notExcluded = pkg: (!(lib.elem (lib.getName pkg) (map lib.getName config.environment.cinnamon.excludePackages)));
 in
 
 {
