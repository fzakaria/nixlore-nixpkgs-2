From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] Revert "nixos/display-managers: install sessionData.desktops"
Date: Sat, 07 Nov 2020 17:08:02 +0000
Message-ID: <103093.patch.8fa9a8aa0229@nixpkgs.nixlore.dev>
In-Reply-To: <103093@nixpkgs.nixlore.dev>
References: <103093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103093/commits/8fa9a8aa02298d738d552cc36af2e816cf03badb
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit d74573d8ae6f02ef0ac1299c862d1b762ba0aad1.

Seems to cause issues with MATE for some reason and not really worth it investigating so close to EOL.

Fixes: https://github.com/NixOS/nixpkgs/issues/100464
---
 nixos/modules/services/x11/display-managers/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 63a99bdfb107..428ca191fd8f 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -438,13 +438,6 @@ in
             )
             [dms wms]
           );
-
-    # Make xsessions and wayland sessions installed at
-    # /run/current-system/sw/share as some programs
-    # have behavior that depends on them being installed
-    environment.systemPackages = [
-      cfg.displayManager.sessionData.desktops
-    ];
   };
 
   imports = [
