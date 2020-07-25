From: "Noah Hendrickson" <nhendrickson@backtrace.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] Fixed a typo when setting ExecStart.
Date: Sat, 25 Jul 2020 18:06:20 +0000
Message-ID: <93836.patch.c7ee344e53b1@nixpkgs.nixlore.dev>
In-Reply-To: <93836@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836/commits/c7ee344e53b176d713a56b3c55375c32cb22ebcf
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/teleport.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
index 0de80768c465..09c3786134e6 100644
--- a/nixos/modules/services/networking/teleport.nix
+++ b/nixos/modules/services/networking/teleport.nix
@@ -27,7 +27,7 @@ let
       pkgs.writeText "teleport.yml" cfg.configText
     else generatedTeleportYml;
 
-  cmdlineArgs = "-c ${teleportYml}";
+  cmdlineArgs = "-c ${teleportYml} --pid-file=/run/teleport.pid";
 
 in
 
@@ -65,7 +65,7 @@ in
         after    = [ "network.target" ];
         serviceConfig = {
           Type = "simple";
-          ExecStart = "${pkgs.teleport}/bin/teleport start ${cmdlineArgs}" --pid-file=/run/teleport.pid;
+          ExecStart = "${pkgs.teleport}/bin/teleport start ${cmdlineArgs}";
           ExecReload = "/run/current-system/sw/bin/kill -HUP $MAINPID";
           PIDFile = "run/teleport.pid";
           Restart = "on-failure";
