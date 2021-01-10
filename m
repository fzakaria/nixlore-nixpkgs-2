From: "Griffin Smith" <root@gws.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fprintd: Use cfg.package instead of pkgs.fprintd
Date: Sun, 10 Jan 2021 16:32:42 +0000
Message-ID: <108962.patch.ee12216b9b49@nixpkgs.nixlore.dev>
In-Reply-To: <108962@nixpkgs.nixlore.dev>
References: <108962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108962/commits/ee12216b9b490b1e249cb9219f9077ca4c89dba3
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the configured package for fprintd in services.dbus.packages and
environment.systemPackages rather than hardcoding pkgs.fprintd.
---
 nixos/modules/services/security/fprintd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
index cbac4ef05b8d..48f8a9616c3e 100644
--- a/nixos/modules/services/security/fprintd.nix
+++ b/nixos/modules/services/security/fprintd.nix
@@ -43,9 +43,9 @@ in
 
   config = mkIf cfg.enable {
 
-    services.dbus.packages = [ pkgs.fprintd ];
+    services.dbus.packages = [ cfg.package ];
 
-    environment.systemPackages = [ pkgs.fprintd ];
+    environment.systemPackages = [ cfg.package ];
 
     systemd.packages = [ cfg.package ];
 
