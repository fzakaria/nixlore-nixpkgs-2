From: "TheSola10" <me@thesola.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-containers: add option for user-specified container dependencies
Date: Mon, 24 Jan 2022 13:05:26 +0000
Message-ID: <156509.patch.7070e31b3be5@nixpkgs.nixlore.dev>
In-Reply-To: <156509@nixpkgs.nixlore.dev>
References: <156509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156509/commits/7070e31b3be55a92c18a966522e1a980c85aa262
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nixos-containers.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 0838a57f0f37..dc5f59bcda11 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -669,6 +669,17 @@ in
               '';
             };
 
+            startAfter = mkOption {
+              type = types.listOf types.str;
+              default = [];
+              example = [ "container@mariadb.service" "nginx.service" ];
+              description = ''
+                List of systemd units to wait for before starting the container.
+                This option can be used to specify dependencies on another
+                container, target or service.
+              '';
+            };
+
             extraFlags = mkOption {
               type = types.listOf types.str;
               default = [];
@@ -789,7 +800,7 @@ in
             {
               wantedBy = [ "machines.target" ];
               wants = [ "network.target" ];
-              after = [ "network.target" ];
+              after = [ "network.target" ] ++ cfg.startAfter;
               restartTriggers = [
                 containerConfig.path
                 config.environment.etc."containers/${name}.conf".source
