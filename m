From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/ripple-data-api: define group
Date: Sat, 18 Sep 2021 16:21:47 +0000
Message-ID: <138441.patch.a654d779fe57@nixpkgs.nixlore.dev>
In-Reply-To: <138441@nixpkgs.nixlore.dev>
References: <138441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138441/commits/a654d779fe57f8bcbf711353d2caa11423495506
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

required after #133166
untested, the module is broken by the removal of couchdb
---
 nixos/modules/misc/ids.nix                      | 2 +-
 nixos/modules/services/misc/ripple-data-api.nix | 4 +++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index c22075de1c93..cfe0157579e6 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -218,7 +218,7 @@ in
       #unifi = 183; dynamically allocated as of 2021-09-17
       uptimed = 184;
       zope2 = 185;
-      ripple-data-api = 186;
+      #ripple-data-api = 186; dynamically allocated as of 2021-09-17
       mediatomb = 187;
       #rdnssd = 188; #dynamically allocated as of 2021-09-18
       ihaskell = 189;
diff --git a/nixos/modules/services/misc/ripple-data-api.nix b/nixos/modules/services/misc/ripple-data-api.nix
index 9fab462f7e3b..93eba98b7d30 100644
--- a/nixos/modules/services/misc/ripple-data-api.nix
+++ b/nixos/modules/services/misc/ripple-data-api.nix
@@ -187,7 +187,9 @@ in {
 
     users.users.ripple-data-api =
       { description = "Ripple data api user";
-        uid = config.ids.uids.ripple-data-api;
+        isSystemUser = true;
+        group = "ripple-data-api";
       };
+    users.groups.ripple-data-api = {};
   };
 }
