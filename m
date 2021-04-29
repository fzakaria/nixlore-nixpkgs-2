From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/cassandra: extraUsers -> users
Date: Thu, 29 Apr 2021 06:57:49 +0000
Message-ID: <121124.patch.58117bc220bf@nixpkgs.nixlore.dev>
In-Reply-To: <121124@nixpkgs.nixlore.dev>
References: <121124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121124/commits/58117bc220bf1092332016ef6e91eac7875291ef
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/cassandra.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
index 9084913e0b2c..820be5085de9 100644
--- a/nixos/modules/services/databases/cassandra.nix
+++ b/nixos/modules/services/databases/cassandra.nix
@@ -470,14 +470,14 @@ in
       }
     ];
     users = mkIf (cfg.user == defaultUser) {
-      extraUsers.${defaultUser} = {
+      users.${defaultUser} = {
         group = cfg.group;
         home = cfg.homeDir;
         createHome = true;
         uid = config.ids.uids.cassandra;
         description = "Cassandra service user";
       };
-      extraGroups.${defaultUser}.gid = config.ids.gids.cassandra;
+      groups.${defaultUser}.gid = config.ids.gids.cassandra;
     };
 
     systemd.services.cassandra = {
