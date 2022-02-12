From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/matomo: want, not require, database service
Date: Sat, 12 Feb 2022 11:08:20 +0000
Message-ID: <159509.patch.a0dcec2c5dd9@nixpkgs.nixlore.dev>
In-Reply-To: <159509@nixpkgs.nixlore.dev>
References: <159509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159509/commits/a0dcec2c5dd97bf727b8094a4a11b48a203dd94d
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Database may be running on a different host.
---
 nixos/modules/services/web-apps/matomo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
index 3a02cd1504e9..8589b04e5111 100644
--- a/nixos/modules/services/web-apps/matomo.nix
+++ b/nixos/modules/services/web-apps/matomo.nix
@@ -165,7 +165,7 @@ in {
       requiredBy = [ "${phpExecutionUnit}.service" ];
       before = [ "${phpExecutionUnit}.service" ];
       # the update part of the script can only work if the database is already up and running
-      requires = [ databaseService ];
+      wants = [ databaseService ];
       after = [ databaseService ];
       path = [ cfg.package ];
       environment.PIWIK_USER_PATH = dataDir;
