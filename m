From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] updated log format
Date: Fri, 02 Dec 2022 22:42:15 +0000
Message-ID: <204191.patch.9933569a6043@nixpkgs.nixlore.dev>
In-Reply-To: <204191@nixpkgs.nixlore.dev>
References: <204191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204191/commits/9933569a604336589bd39f9654bd1fd5dc7227fd
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/headscale.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index 0334c5a00bab..b5cc469e48df 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -188,6 +188,15 @@ in
         };
       };
 
+      logFormat = mkOption {
+        type = types.str;
+        default = "text";
+        description = lib.mdDoc ''
+          'text' or 'json'
+        '';
+        example = "json";
+      };
+
       logLevel = mkOption {
         type = types.str;
         default = "info";
@@ -369,8 +378,11 @@ in
       db_type = mkDefault cfg.database.type;
       db_path = mkDefault cfg.database.path;
 
-      log_level = mkDefault cfg.logLevel;
-
+      log {
+        format = mkDefault cfg.logFormat;
+        level = mkDefault cfg.logLevel;
+      };
+      
       dns_config = {
         nameservers = mkDefault cfg.dns.nameservers;
         domains = mkDefault cfg.dns.domains;
