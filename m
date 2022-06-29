From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cachix-agent: properly handle not restarting the service
Date: Wed, 29 Jun 2022 22:51:07 +0000
Message-ID: <179638.patch.67c515d88b70@nixpkgs.nixlore.dev>
In-Reply-To: <179638@nixpkgs.nixlore.dev>
References: <179638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179638/commits/67c515d88b70244159df465929a775a4af99e82f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7b135ac8ebf53e4e2c94cc9340f6199801d42e4)
---
 nixos/modules/services/system/cachix-agent/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/cachix-agent/default.nix b/nixos/modules/services/system/cachix-agent/default.nix
index f11d80d244d2..30c0b1809679 100644
--- a/nixos/modules/services/system/cachix-agent/default.nix
+++ b/nixos/modules/services/system/cachix-agent/default.nix
@@ -45,8 +45,11 @@ in {
       after = ["network-online.target"];
       path = [ config.nix.package ];
       wantedBy = [ "multi-user.target" ];
+
       # don't restart while changing
-      reloadIfChanged = true;
+      restartIfChanged = false;
+      unitConfig.X-StopOnRemoval = false;
+
       environment.USER = "root";
       serviceConfig = {
         Restart = "on-failure";
