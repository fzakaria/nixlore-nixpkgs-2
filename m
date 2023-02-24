From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/gitea: don't use optionalAttrs
Date: Fri, 24 Feb 2023 13:09:56 +0000
Message-ID: <218020.patch.42bf25738077@nixpkgs.nixlore.dev>
In-Reply-To: <218020@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020/commits/42bf25738077a0a98278db753ce57ec534f8f22e
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't want to do things around the module system here
---
 nixos/modules/services/misc/gitea.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index 753c6bc969fd..e1493eb5bc26 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -786,7 +786,7 @@ in
         ];
       };
 
-    services.postgresql = lib.optionalAttrs (usePostgresql && cfg.database.createDatabase) {
+    services.postgresql = lib.mkIf (usePostgresql && cfg.database.createDatabase) {
       enable = lib.mkDefault true;
 
       ensureDatabases = [ cfg.database.name ];
@@ -798,7 +798,7 @@ in
       ];
     };
 
-    services.mysql = lib.optionalAttrs (useMysql && cfg.database.createDatabase) {
+    services.mysql = lib.mkIf (useMysql && cfg.database.createDatabase) {
       enable = lib.mkDefault true;
       package = lib.mkDefault pkgs.mariadb;
 
