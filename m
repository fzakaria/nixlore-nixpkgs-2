From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana: add isDefault option
Date: Thu, 13 Apr 2023 20:18:29 +0000
Message-ID: <226073.patch.07533ad78530@nixpkgs.nixlore.dev>
In-Reply-To: <226073@nixpkgs.nixlore.dev>
References: <226073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226073/commits/07533ad785300d8fb424e6d2a61cb477e6403b64
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/grafana.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 5a8c65b9dc3f..c7e5fbc4d97f 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -132,6 +132,11 @@ let
         default = false;
         description = lib.mdDoc "Allow users to edit datasources from the UI.";
       };
+      isDefault = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc "Toggles whether the data source is pre-selected for new panels. You can set only one default datasource per organization.";
+      };
       secureJsonData = mkOption {
         type = types.nullOr types.attrs;
         default = null;
