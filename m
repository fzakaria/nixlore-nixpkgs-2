From: "Mike Placentra" <m@mikepii.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/roon-server: persist installation ID to avoid re-login
Date: Thu, 01 Dec 2022 06:00:09 +0000
Message-ID: <203872.patch.518ef4d8d87d@nixpkgs.nixlore.dev>
In-Reply-To: <203872@nixpkgs.nixlore.dev>
References: <203872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203872/commits/518ef4d8d87d763acec0b0c8e4c1bd19ca2f6373
X-GitHub-Login: mikepii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set environment variable ROON_ID_DIR to the same value as ROON_DATA_DIR
so that it knows it's the same installation after a restart.
Otherwise, each time the server process restarts, the user will need
to log in, and configure any server-local audio devices, again.

This environment variable was found in Roon's "easy installer" script:
https://help.roonlabs.com/portal/en/kb/articles/linux-install#The_Easy_Installer_Recommended
---
 nixos/modules/services/audio/roon-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/roon-server.nix b/nixos/modules/services/audio/roon-server.nix
index 4764ee3e598f..74cae909f5db 100644
--- a/nixos/modules/services/audio/roon-server.nix
+++ b/nixos/modules/services/audio/roon-server.nix
@@ -40,6 +40,7 @@ in {
       wantedBy = [ "multi-user.target" ];
 
       environment.ROON_DATAROOT = "/var/lib/${name}";
+      environment.ROON_ID_DIR = "/var/lib/${name}";
 
       serviceConfig = {
         ExecStart = "${pkgs.roon-server}/bin/RoonServer";
