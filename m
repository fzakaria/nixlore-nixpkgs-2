From: "zeronobody0" <42700650+zeronobody0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove "LOCALE" option from akkoma module
Date: Sun, 07 May 2023 08:51:38 +0000
Message-ID: <230471.patch.9ea63d46537a@nixpkgs.nixlore.dev>
In-Reply-To: <230471@nixpkgs.nixlore.dev>
References: <230471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230471/commits/9ea63d46537ac97f84ce2f316ffe2327cb93c9bd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was causing errors, please can someone fix this?
---
 nixos/modules/services/web-apps/akkoma.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index 8d1775258612..0a8ecf565090 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -265,8 +265,7 @@ let
         psql -tAc "CREATE DATABASE "${escapeShellArg (escapeSqlId db.database)}"
           OWNER "${escapeShellArg (escapeSqlId db.username)}"
           TEMPLATE template0
-          ENCODING 'utf8'
-          LOCALE 'C'"
+          ENCODING 'utf8'"
 
       psql -f "$setupSql"
     '';
