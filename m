From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: wait for postgresql.service
Date: Thu, 01 Sep 2022 16:01:41 +0000
Message-ID: <189300.patch.64faf49d6fab@nixpkgs.nixlore.dev>
In-Reply-To: <189300@nixpkgs.nixlore.dev>
References: <189300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189300/commits/64faf49d6faba88117606be83b09f61c807cb2cb
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When configured with `dbtype = "pgsql"`, the `nextcloud-setup` service
should require that `postgresql.service` be running in order to run,
otherwise it fails to connect to the DB and craps out.
---
 nixos/modules/services/web-apps/nextcloud.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index fdbaa90ebb7a..9fba4118e152 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -841,6 +841,8 @@ in {
         in {
           wantedBy = [ "multi-user.target" ];
           before = [ "phpfpm-nextcloud.service" ];
+          after = optional (cfg.config.dbtype == "pgsql") "postgresql.service";
+          requires = optional (cfg.config.dbtype == "pgsql") "postgresql.service";
           path = [ occ ];
           script = ''
             ${optionalString (c.dbpassFile != null) ''
