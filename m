From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/grafana: error when insecure default credentials are used
Date: Thu, 27 Oct 2022 18:40:41 +0000
Message-ID: <198113.patch.ec673cd95922@nixpkgs.nixlore.dev>
In-Reply-To: <198113@nixpkgs.nixlore.dev>
References: <198113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198113/commits/ec673cd95922bc16a5047672babba5c0b325cd15
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/grafana.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 414d5cfe9dfd..6b180dd8ec35 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -473,7 +473,6 @@ in {
                 to work around that. Look at the documentation for details:
                 <https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#file-provider>
               '';
-              default = "admin";
               type = types.str;
             };
 
@@ -485,7 +484,6 @@ in {
                 to work around that. Look at the documentation for details:
                 <https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#file-provider>
               '';
-              default = "SW2YcwTIb9zpOOhoPsMm";
               type = types.str;
             };
           };
@@ -1241,6 +1239,14 @@ in {
         assertion = cfg.provision.alerting.muteTimings.settings == null || cfg.provision.alerting.muteTimings.path == null;
         message = "Cannot set both mute timings settings and mute timings path";
       }
+      {
+        assertion = cfg.settings.security.admin_password == "admin";
+        message = "The default adminstrator user named 'admin' uses the insecure default password 'admin'";
+      }
+      {
+        assertion = cfg.settings.security.secret_key == "SW2YcwTIb9zpOOhoPsMm";
+        message = "The default, publicly known and insecure signing key 'SW2YcwTIb9zpOOhoPsMm' is used.";
+      }
     ];
 
     systemd.services.grafana = {
