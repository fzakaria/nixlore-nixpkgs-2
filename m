From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] nixos/grafana: make warning more clear
Date: Wed, 02 Nov 2022 11:36:07 +0000
Message-ID: <199150.patch.6ee5ae3e4851@nixpkgs.nixlore.dev>
In-Reply-To: <199150@nixpkgs.nixlore.dev>
References: <199150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199150/commits/6ee5ae3e48512344e4ebed043cb62ce17417a33a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/grafana.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index d8dc4d1124f1..2d25ce93c4fc 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -1183,7 +1183,7 @@ in {
         doesntUseFileProvider cfg.settings.security.admin_password "admin"
       ) ''
         Grafana passwords will be stored as plaintext in the Nix store!
-        Use file/env provider or an env-var instead.
+        Use file provider or an env-var instead.
       '')
       # Warn about deprecated notifiers.
       ++ (optional (cfg.provision.notifiers != []) ''
@@ -1203,7 +1203,7 @@ in {
         in any declarationUnsafe datasourcesToCheck
       ) ''
         Declarations in the `secureJsonData`-block of a datasource will be leaked to the
-        Nix store unless a file/env-provider or an env-var is used!
+        Nix store unless a file-provider or an env-var is used!
       '')
       ++ (optional (
         any (x: x.secure_settings != null) cfg.provision.notifiers
