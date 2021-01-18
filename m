From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] nixos/nomad: add settingsFiles configuration option to nomad service
Date: Mon, 18 Jan 2021 13:42:32 +0000
Message-ID: <109761.patch.ae3e0ebb91e3@nixpkgs.nixlore.dev>
In-Reply-To: <109761@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761/commits/ae3e0ebb91e3842d74e2e3964001a6adf0c10654
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nomad.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
index 6c151175e5bd..c36e574c2dad 100644
--- a/nixos/modules/services/networking/nomad.nix
+++ b/nixos/modules/services/networking/nomad.nix
@@ -49,6 +49,18 @@ in
         '';
       };
 
+      settingsFiles = mkOption {
+        type = types.listOf (types.oneOf [ types.path types.str ]);
+        default = [];
+        description = ''
+          Additional settings files used to configure nomad. These files
+          will be watched for changes.
+        '';
+        example = literalExample ''
+          [ "/etc/awesome.nomad.json" ]
+        '';
+      };
+
       settings = mkOption {
         type = format.type;
         default = {};
@@ -89,7 +101,8 @@ in
       wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
-      restartTriggers = [ config.environment.etc."nomad.json".source ];
+      restartTriggers = [ config.environment.etc."nomad.json".source ]
+        ++ cfg.settingsFiles;
 
       path = cfg.extraPackages ++ (with pkgs; [
         # Client mode requires at least the following:
@@ -101,7 +114,8 @@ in
       serviceConfig = {
         DynamicUser = cfg.dropPrivileges;
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
-        ExecStart = "${cfg.package}/bin/nomad agent -config=/etc/nomad.json";
+        ExecStart = "${cfg.package}/bin/nomad agent" +
+          concatMapStrings (file: " -config=${file}") (["/etc/nomad.json"] ++ cfg.settingsFiles);
         KillMode = "process";
         KillSignal = "SIGINT";
         LimitNOFILE = 65536;
