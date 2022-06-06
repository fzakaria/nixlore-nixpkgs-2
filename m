From: "Malte Tammena" <malte.tammena@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Increase override priority for DeviceAllow
Date: Mon, 06 Jun 2022 13:44:16 +0000
Message-ID: <176553.patch.488aa85ca13a@nixpkgs.nixlore.dev>
In-Reply-To: <176553@nixpkgs.nixlore.dev>
References: <176553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176553/commits/488aa85ca13ac6d432838cd2aca89351abd34978
X-GitHub-Login: MalteT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/smartctl.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix b/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
index bac98364538d..6fa03b5380c4 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
@@ -50,7 +50,7 @@ in {
         "CAP_SYS_ADMIN"
       ];
       DevicePolicy = "closed";
-      DeviceAllow = lib.mkOverride 100 (
+      DeviceAllow = lib.mkOverride 50 (
         if cfg.devices != [] then
           cfg.devices
         else [
