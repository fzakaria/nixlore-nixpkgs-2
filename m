From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/grafana: ensure that declarative prometheus data-sources don't use direct access
Date: Wed, 12 Oct 2022 18:48:13 +0000
Message-ID: <195703.patch.0df6c52026a2@nixpkgs.nixlore.dev>
In-Reply-To: <195703@nixpkgs.nixlore.dev>
References: <195703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195703/commits/0df6c52026a2adc58e1adff0baedbfc35c818f2b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for that was permanently dropped in Grafana 9.2.0, see also
https://github.com/grafana/grafana/commit/f30795b0884dd3485423a12d7d7d0860453967a7
---
 nixos/modules/services/monitoring/grafana.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index fd3418b8f6bd..15ca11a2e164 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -720,6 +720,12 @@ in {
         assertion = cfg.smtp.password != opt.smtp.password.default -> cfg.smtp.passwordFile == null;
         message = "Cannot set both password and passwordFile";
       }
+      {
+        assertion = all
+          ({ type, access, ... }: type == "prometheus" -> access != "direct")
+          cfg.provision.datasources;
+        message = "For datasources of type `prometheus`, the `direct` access mode is not supported anymore (since Grafana 9.2.0)";
+      }
     ];
 
     systemd.services.grafana = {
