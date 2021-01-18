From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] nixos/nomad: remove cfg.extraSettingsPaths from restartTriggers
Date: Mon, 18 Jan 2021 13:42:37 +0000
Message-ID: <109761.patch.fc102bfe2843@nixpkgs.nixlore.dev>
In-Reply-To: <109761@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761/commits/fc102bfe2843babb93e48b02a311f1ed2114cefb
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nomad.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
index 68ecaaec4ad5..f65194866ae6 100644
--- a/nixos/modules/services/networking/nomad.nix
+++ b/nixos/modules/services/networking/nomad.nix
@@ -101,8 +101,7 @@ in
       wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
-      restartTriggers = [ config.environment.etc."nomad.json".source ]
-        ++ cfg.extraSettingsPaths;
+      restartTriggers = [ config.environment.etc."nomad.json".source ];
 
       path = cfg.extraPackages ++ (with pkgs; [
         # Client mode requires at least the following:
