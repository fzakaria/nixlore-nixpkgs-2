From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] nixos/weblate: remove unneeded code
Date: Fri, 22 Apr 2022 14:03:17 +0000
Message-ID: <169797.patch.f5fdb8b8492c@nixpkgs.nixlore.dev>
In-Reply-To: <169797@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797/commits/f5fdb8b8492cc07dc06119d60b0e7db044306367
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/weblate.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index dc578d6081ee..695217321991 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -385,9 +385,6 @@ in
       packages = [ weblate-env pkgs.weblate ] ++ weblatePath;
     };
 
-    # TODO remove
-    environment.systemPackages = config.users.users.weblate.packages;
-
     users.groups.weblate.members = [ config.services.nginx.user ];
   };
 
