From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] nixos/nomad: refer to extraSettingsPaths variable
Date: Mon, 18 Jan 2021 13:42:35 +0000
Message-ID: <109761.patch.b1ee24e93974@nixpkgs.nixlore.dev>
In-Reply-To: <109761@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761/commits/b1ee24e93974844c1e138dc1c30486eb5c10f160
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nomad.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
index 3816f26fcbb0..68ecaaec4ad5 100644
--- a/nixos/modules/services/networking/nomad.nix
+++ b/nixos/modules/services/networking/nomad.nix
@@ -102,7 +102,7 @@ in
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
       restartTriggers = [ config.environment.etc."nomad.json".source ]
-        ++ cfg.settingsFiles;
+        ++ cfg.extraSettingsPaths;
 
       path = cfg.extraPackages ++ (with pkgs; [
         # Client mode requires at least the following:
@@ -115,7 +115,7 @@ in
         DynamicUser = cfg.dropPrivileges;
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         ExecStart = "${cfg.package}/bin/nomad agent -config=/etc/nomad.json" +
-          concatMapStrings (file: " -config=${file}") cfg.settingsFiles;
+          concatMapStrings (file: " -config=${file}") cfg.extraSettingsPaths;
         KillMode = "process";
         KillSignal = "SIGINT";
         LimitNOFILE = 65536;
