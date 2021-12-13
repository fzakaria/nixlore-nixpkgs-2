From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/miniflux: allow overriding CREATE_ADMIN
Date: Mon, 13 Dec 2021 14:49:06 +0000
Message-ID: <150546.patch.84b5154bb438@nixpkgs.nixlore.dev>
In-Reply-To: <150546@nixpkgs.nixlore.dev>
References: <150546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150546/commits/84b5154bb438330c387bf7acd8515083caade250
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow users to disable automatic admin account creation.
---
 nixos/modules/services/web-apps/miniflux.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
index 026bde2a92df..f777342b78de 100644
--- a/nixos/modules/services/web-apps/miniflux.nix
+++ b/nixos/modules/services/web-apps/miniflux.nix
@@ -67,7 +67,7 @@ in
       LISTEN_ADDR = mkDefault "localhost:8080";
       DATABASE_URL = "postgresql://${dbUser}:${dbPassword}@${dbHost}/${dbName}?sslmode=disable";
       RUN_MIGRATIONS = "1";
-      CREATE_ADMIN = "1";
+      CREATE_ADMIN = mkDefault "1";
     };
 
     services.postgresql.enable = true;
