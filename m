From: "Daniel Beecham" <daniel@lunix.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/locate: clarification in warning message
Date: Mon, 16 May 2022 09:32:20 +0000
Message-ID: <173247.patch.da06e2b9984b@nixpkgs.nixlore.dev>
In-Reply-To: <173247@nixpkgs.nixlore.dev>
References: <173247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173247/commits/da06e2b9984b64a5c6952943207884056bf8a047
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/locate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
index 192c9ec413cb..adca9972e397 100644
--- a/nixos/modules/misc/locate.nix
+++ b/nixos/modules/misc/locate.nix
@@ -250,7 +250,7 @@ in
     };
 
     warnings = optional (isMorPLocate && cfg.localuser != null)
-      "mlocate does not support the services.locate.localuser option; updatedb will run as root. (Silence with services.locate.localuser = null.)"
+      "mlocate/plocate does not support the services.locate.localuser option; updatedb will run as root. (Silence with services.locate.localuser = null.)"
     ++ optional (isFindutils && cfg.pruneNames != [ ])
       "findutils locate does not support pruning by directory component"
     ++ optional (isFindutils && cfg.pruneBindMounts)
