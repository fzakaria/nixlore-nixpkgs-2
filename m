From: "Jake Stanger" <mail@jstanger.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/pterodactyl-daemon: fix using wrong package name
Date: Sun, 07 Jun 2020 17:22:47 +0000
Message-ID: <89753.patch.9de3882872bc@nixpkgs.nixlore.dev>
In-Reply-To: <89753@nixpkgs.nixlore.dev>
References: <89753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89753/commits/9de3882872bc4e385dff9ef5671949187b3002ba
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/pterodactyl-daemon.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/games/pterodactyl-daemon.nix b/nixos/modules/services/games/pterodactyl-daemon.nix
index 4917128504b1..6ffaebdd9be4 100644
--- a/nixos/modules/services/games/pterodactyl-daemon.nix
+++ b/nixos/modules/services/games/pterodactyl-daemon.nix
@@ -68,7 +68,7 @@ in
                 WorkingDirectory = daemonDir;
                 LimitNOFILE = 4096;
                 PIDFile = "/var/run/wings/daemon.pid";
-                ExecStart = "${pkgs.nodejs}/bin/node ${pkgs.pterodactylDaemon}/lib/node_modules/pteronode/src/index.js";
+                ExecStart = "${pkgs.nodejs}/bin/node ${pkgs.pterodactyl-daemon}/lib/node_modules/pteronode/src/index.js";
                 Restart = "on-failure";
                 StartLimitInterval = 600;
             };
@@ -78,4 +78,4 @@ in
 
         virtualisation.docker.enable = true;
     };
-}
\ No newline at end of file
+}
