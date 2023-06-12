From: "Felix Dietze" <felix.dietze@rwth-aachen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix herbstluftwm session command
Date: Mon, 12 Jun 2023 14:23:06 +0000
Message-ID: <237364.patch.7cfeb768e5f2@nixpkgs.nixlore.dev>
In-Reply-To: <237364@nixpkgs.nixlore.dev>
References: <237364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237364/commits/7cfeb768e5f2a160075d8736101444c10f1c5ea6
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/herbstluftwm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/herbstluftwm.nix b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
index 816cbb36cafd..93705ada116d 100644
--- a/nixos/modules/services/x11/window-managers/herbstluftwm.nix
+++ b/nixos/modules/services/x11/window-managers/herbstluftwm.nix
@@ -40,7 +40,7 @@ in
             (cfg.configFile != null)
             ''-c "${cfg.configFile}"''
             ;
-        in "${cfg.package}/bin/herbstluftwm ${configFileClause}";
+        in "${cfg.package}/bin/herbstluftwm ${configFileClause} &";
     };
     environment.systemPackages = [ cfg.package ];
   };
