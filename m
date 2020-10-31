From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] nixos/fossil-server: change jsmode option type to enum
Date: Sat, 31 Oct 2020 11:38:58 +0000
Message-ID: <102221.patch.4f97779dd558@nixpkgs.nixlore.dev>
In-Reply-To: <102221@nixpkgs.nixlore.dev>
References: <102221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102221/commits/4f97779dd558eb96d4f0434a97d67b3fca1c1ff3
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/fossil-server.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/development/fossil-server.nix b/nixos/modules/services/development/fossil-server.nix
index 5930208a79d0..8e74562aa173 100644
--- a/nixos/modules/services/development/fossil-server.nix
+++ b/nixos/modules/services/development/fossil-server.nix
@@ -57,8 +57,8 @@ in
     };
 
     jsmode = mkOption {
-      type = types.str;
-      default = "";
+      type = types.nullOr (types.enum [ "inline" "separate" "bundled" ]);
+      default = null;
       example = "inline";
       description = ''
           Determine how JavaScript is delivered with pages.
@@ -124,7 +124,7 @@ in
         + (optionalString (cfg.baseurl != "") "--baseurl ${cfg.baseurl} ")
         + (optionalString (cfg.extroot != "") "--extroot ${cfg.extroot} ")
         + (optionalString (cfg.files != "") "--files ${cfg.files} ")
-        + (optionalString (cfg.jsmode != "") "--jsmode  ${cfg.jsmode} ")
+        + (optionalString (cfg.jsmode != null) "--jsmode  ${cfg.jsmode} ")
         + (optionalString (cfg.maxLatency > 0) "--max-latency  ${toString cfg.maxLatency} ")
         + (optionalString cfg.nocompress "--nocompress ")
         + (optionalString cfg.https "--https ")
