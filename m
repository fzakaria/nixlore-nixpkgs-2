From: "Yannick Markus" <ym@ymarkus.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncoid: add "mount" to localSourceAllow
Date: Fri, 31 Dec 2021 11:41:26 +0000
Message-ID: <152916.patch.f463749a157b@nixpkgs.nixlore.dev>
In-Reply-To: <152916@nixpkgs.nixlore.dev>
References: <152916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152916/commits/f463749a157ba6f7be46706e6cd9b0508c23b002
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/syncoid.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
index 4df10f5ee02b..076068392ac7 100644
--- a/nixos/modules/services/backup/syncoid.nix
+++ b/nixos/modules/services/backup/syncoid.nix
@@ -132,8 +132,8 @@ in
 
     localSourceAllow = mkOption {
       type = types.listOf types.str;
-      # Permissions snapshot and destroy are in case --no-sync-snap is not used
-      default = [ "bookmark" "hold" "send" "snapshot" "destroy" ];
+      # Permissions mount, snapshot and destroy are in case --no-sync-snap is not used
+      default = [ "bookmark" "hold" "mount" "send" "snapshot" "destroy" ];
       description = ''
         Permissions granted for the <option>services.syncoid.user</option> user
         for local source datasets. See
