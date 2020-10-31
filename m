From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] nixos/fossil-server: add localhost option
Date: Sat, 31 Oct 2020 11:39:07 +0000
Message-ID: <102221.patch.27982e56ca99@nixpkgs.nixlore.dev>
In-Reply-To: <102221@nixpkgs.nixlore.dev>
References: <102221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102221/commits/27982e56ca99676e48e9b63905da1cc350c9fabc
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/fossil-server.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/development/fossil-server.nix b/nixos/modules/services/development/fossil-server.nix
index cd4f9d269a1a..dbd49589f936 100644
--- a/nixos/modules/services/development/fossil-server.nix
+++ b/nixos/modules/services/development/fossil-server.nix
@@ -47,6 +47,12 @@ in
       description = "Comma-separated list of glob patterns for static files";
     };
 
+    localhost = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Listen on 127.0.0.1 only";
+    };
+
     https = mkOption {
       type = types.bool;
       default = false;
@@ -148,6 +154,7 @@ in
         + (optionalString cfg.https "--https ")
         + (optionalString cfg.nossl "--nossl ")
         + (optionalString cfg.repolist "--repolist ")
+        + (optionalString cfg.localhost "--localhost ")
         + "--port ${toString cfg.port} "
         + cfg.repository;
 
