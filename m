From: "EvanPiro" <dev.evanpiro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] refactor cred logic
Date: Wed, 14 Sep 2022 15:10:12 +0000
Message-ID: <191201.patch.d5bcbfe7149d@nixpkgs.nixlore.dev>
In-Reply-To: <191201@nixpkgs.nixlore.dev>
References: <191201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191201/commits/d5bcbfe7149daaaeb39f4e0baab0b4b9777cdd32
X-GitHub-Login: EvanPiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/postgrest.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/postgrest.nix b/nixos/modules/services/networking/postgrest.nix
index 0d8ee6fa839e..f412dcbe374c 100644
--- a/nixos/modules/services/networking/postgrest.nix
+++ b/nixos/modules/services/networking/postgrest.nix
@@ -99,15 +99,14 @@ in {
       wantedBy = ["multi-user.target"];
       after = ["postgresql.service"];
       script = let
+        credentials =
+          if cfg.postgresPassword == null
+          then cfg.postgresUser
+          else "${cfg.postgresUser}:${cfg.postgresPassword}";
         dbURI =
           if cfg.dbURI != null
           then cfg.dbURI
-          else
-            let credentials =
-              if cfg.postgresPassword == null
-              then cfg.postgresUser
-              else "${cfg.postgresUser}:${cfg.postgresPassword}";
-            in "postgres://${credentials}@${cfg.postgresHost}:${toString cfg.postgresPort}/${cfg.postgresDatabase}";
+          else "postgres://${credentials}@${cfg.postgresHost}:${toString cfg.postgresPort}/${cfg.postgresDatabase}";
         postgrestConfig = pkgs.writeText "postgrest.conf" ''
           db-uri = "${dbURI}"
           server-port = ${toString cfg.port}
