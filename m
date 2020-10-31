From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] nixos/fossil-server: remove nojail option
Date: Sat, 31 Oct 2020 11:38:57 +0000
Message-ID: <102221.patch.ddebaab6b829@nixpkgs.nixlore.dev>
In-Reply-To: <102221@nixpkgs.nixlore.dev>
References: <102221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102221/commits/ddebaab6b82918fb19d0ab1aaebf2550ffa63137
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/fossil-server.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/nixos/modules/services/development/fossil-server.nix b/nixos/modules/services/development/fossil-server.nix
index a9ed931f8f06..5930208a79d0 100644
--- a/nixos/modules/services/development/fossil-server.nix
+++ b/nixos/modules/services/development/fossil-server.nix
@@ -85,12 +85,6 @@ in
       description = "Do not compress HTTP replies";
     };
 
-    nojail = mkOption {
-      type = types.bool;
-      default = false;
-      description = "Drop root privileges but do not enter the chroot jail";
-    };
-
     nossl = mkOption {
       type = types.bool;
       default = false;
@@ -134,7 +128,6 @@ in
         + (optionalString (cfg.maxLatency > 0) "--max-latency  ${toString cfg.maxLatency} ")
         + (optionalString cfg.nocompress "--nocompress ")
         + (optionalString cfg.https "--https ")
-        + (optionalString cfg.nojail "--nojail ")
         + (optionalString cfg.nossl "--nossl ")
         + (optionalString cfg.repolist "--repolist ")
         + "--port ${toString cfg.port} "
