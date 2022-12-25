From: "Shiva Kaul" <shiva.kaul@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/postgresql: always pass port to psql
Date: Sun, 25 Dec 2022 21:08:15 +0000
Message-ID: <207736.patch.be346806bdf2@nixpkgs.nixlore.dev>
In-Reply-To: <207736@nixpkgs.nixlore.dev>
References: <207736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207736/commits/be346806bdf2629a862bce825066d925f156cbf5
X-GitHub-Login: shivak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If both a nonstandard port and a nonstandard socket directory are used, then both must be passed to `psql`, since the socket filename includes the port number.
---
 nixos/modules/services/databases/postgresql.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 57632b0cc48b..66c915f7dd31 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -520,9 +520,9 @@ in
 
         # Wait for PostgreSQL to be ready to accept connections.
         postStart = let  
-          connection = if (cfg.socketDir == null) then "--port=${toString cfg.port}" else "--host=${toString cfg.socketDir}";
+          host = if (cfg.socketDir == null) then "" else "--host=${toString cfg.socketDir}";
           in ''
-            PSQL="psql ${connection}"
+            PSQL="psql --port=${toString cfg.port} ${host}"
 
             while ! $PSQL -d postgres -c "" 2> /dev/null; do
                 if ! kill -0 "$MAINPID"; then exit 1; fi
