From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus.exporters.smartctl: Allow RAWIO
Date: Thu, 27 Jan 2022 18:15:07 +0000
Message-ID: <157030.patch.e7ff1eaf218a@nixpkgs.nixlore.dev>
In-Reply-To: <157030@nixpkgs.nixlore.dev>
References: <157030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157030/commits/e7ff1eaf218a6db973c53c2578a0d4574749501a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the exporter to perform SCSI commands and interact with hpsa
and cciss devices.

(cherry picked from commit f860b289d4d7a45c38b7dbe8f74bf0d09d86f313)
---
 .../services/monitoring/prometheus/exporters/smartctl.nix       | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix b/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
index b6416b93e69c..437604748b3e 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix
@@ -41,9 +41,11 @@ in {
   serviceOpts = {
     serviceConfig = {
       AmbientCapabilities = [
+        "CAP_RAW_SYSIO"
         "CAP_SYS_ADMIN"
       ];
       CapabilityBoundingSet = [
+        "CAP_RAW_SYSIO"
         "CAP_SYS_ADMIN"
       ];
       DevicePolicy = "closed";
