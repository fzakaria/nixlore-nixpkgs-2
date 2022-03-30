From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] nixos/mattermost: fix evaluation with Nix >= 2.6
Date: Wed, 30 Mar 2022 02:21:27 +0000
Message-ID: <166351.patch.e1e5358f3395@nixpkgs.nixlore.dev>
In-Reply-To: <166351@nixpkgs.nixlore.dev>
References: <166351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166351/commits/e1e5358f3395676caaab8f6275423427b24f70e2
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mattermost.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
index f5c2c356afce..ddab973c2b2f 100644
--- a/nixos/modules/services/web-apps/mattermost.nix
+++ b/nixos/modules/services/web-apps/mattermost.nix
@@ -7,7 +7,12 @@ let
   cfg = config.services.mattermost;
 
   defaultConfig = builtins.fromJSON (builtins.replaceStrings [ "\\u0026" ] [ "&" ]
-    (readFile "${pkgs.mattermost}/config/config.json")
+    # Use `unsafeDiscardStringContext` to support evaluation with Nix >= 2.6 where the
+    # string passed to `fromJSON` is not allowed to have a context.
+    # This is safe because `config.json` does not reference any store paths.
+    (builtins.unsafeDiscardStringContext
+      (readFile "${pkgs.mattermost}/config/config.json")
+    )
   );
 
   database = "postgres://${cfg.localDatabaseUser}:${cfg.localDatabasePassword}@localhost:5432/${cfg.localDatabaseName}?sslmode=disable&connect_timeout=10";
