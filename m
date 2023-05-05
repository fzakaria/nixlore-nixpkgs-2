From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] cachix-watch-store: restart indefinitely
Date: Fri, 05 May 2023 21:49:50 +0000
Message-ID: <230213.patch.d1f57fe16460@nixpkgs.nixlore.dev>
In-Reply-To: <230213@nixpkgs.nixlore.dev>
References: <230213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230213/commits/d1f57fe16460fbdcb68434e904b99c111fb01b5b
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1d85cfbd778332b703846baf86350dd8dc72653e)
---
 nixos/modules/services/system/cachix-watch-store.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/system/cachix-watch-store.nix b/nixos/modules/services/system/cachix-watch-store.nix
index ec73c0bcdcfe..b58e3e74d405 100644
--- a/nixos/modules/services/system/cachix-watch-store.nix
+++ b/nixos/modules/services/system/cachix-watch-store.nix
@@ -62,7 +62,13 @@ in
       after = [ "network-online.target" ];
       path = [ config.nix.package ];
       wantedBy = [ "multi-user.target" ];
+      unitConfig = {
+        # allow to restart indefinitely
+        StartLimitIntervalSec = 0;
+      };
       serviceConfig = {
+        # don't put too much stress on the machine when restarting
+        RestartSec = 1;
         # we don't want to kill children processes as those are deployments
         KillMode = "process";
         Restart = "on-failure";
