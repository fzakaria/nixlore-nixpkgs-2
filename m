From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/games/minecraft-server.nix
Date: Thu, 21 Jul 2022 19:11:21 +0000
Message-ID: <182369.patch.f57bdf8e68f6@nixpkgs.nixlore.dev>
In-Reply-To: <182369@nixpkgs.nixlore.dev>
References: <182369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182369/commits/f57bdf8e68f6ec4856e6532452d001cb7f4fc7ae
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63cdae620be26b94eb240def6e3b11c44ecb7850)
---
 nixos/modules/services/games/minecraft-server.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
index 5370db9f56e9..309fe43eaf4c 100644
--- a/nixos/modules/services/games/minecraft-server.nix
+++ b/nixos/modules/services/games/minecraft-server.nix
@@ -22,11 +22,11 @@ let
   '' + concatStringsSep "\n" (mapAttrsToList
     (n: v: "${n}=${cfgToString v}") cfg.serverProperties));
 
-  stopScript = pkgs.writeShellScript "minecraft-stop" ''
+  stopScript = pkgs.writeShellScript "minecraft-server-stop" ''
     echo stop > ${config.systemd.sockets.minecraft-server.socketConfig.ListenFIFO}
 
-    # Wait for the PID of the minecraft server to dissapear before
-    # returning, so systemd doesnt attempt to SIGKILL it.
+    # Wait for the PID of the minecraft server to disappear before
+    # returning, so systemd doesn't attempt to SIGKILL it.
     while kill -0 "$1" 2> /dev/null; do
       sleep 1s
     done
