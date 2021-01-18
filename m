From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] nixos/nomad: make variable name accurate
Date: Mon, 18 Jan 2021 13:42:41 +0000
Message-ID: <109761.patch.180006b23f82@nixpkgs.nixlore.dev>
In-Reply-To: <109761@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761/commits/180006b23f82c790451d9f22e3110530643d116b
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nomad.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
index bef4eaf87157..dafdae0c327b 100644
--- a/nixos/modules/services/networking/nomad.nix
+++ b/nixos/modules/services/networking/nomad.nix
@@ -113,7 +113,7 @@ in
         DynamicUser = cfg.dropPrivileges;
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         ExecStart = "${cfg.package}/bin/nomad agent -config=/etc/nomad.json" +
-          concatMapStrings (file: " -config=${file}") cfg.extraSettingsPaths;
+          concatMapStrings (path: " -config=${path}") cfg.extraSettingsPaths;
         KillMode = "process";
         KillSignal = "SIGINT";
         LimitNOFILE = 65536;
