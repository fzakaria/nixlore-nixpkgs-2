From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/k3s: Change dependency to `network.service`
Date: Mon, 09 Nov 2020 19:30:28 +0000
Message-ID: <103228.patch.0b7c8b92f4a3@nixpkgs.nixlore.dev>
In-Reply-To: <103228@nixpkgs.nixlore.dev>
References: <103228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103228/commits/0b7c8b92f4a3051b618eb4e0149e519132bb8b78
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 nixos/modules/services/cluster/k3s/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
index 28805fd30049..c5692372ae27 100644
--- a/nixos/modules/services/cluster/k3s/default.nix
+++ b/nixos/modules/services/cluster/k3s/default.nix
@@ -78,8 +78,8 @@ in
 
     systemd.services.k3s = {
       description = "k3s service";
-      after = [ "network-online.service" "firewall.service" ] ++ (optional cfg.docker "docker.service");
-      wants = [ "network-online.service" "firewall.service" ];
+      after = [ "network.service" "firewall.service" ] ++ (optional cfg.docker "docker.service");
+      wants = [ "network.service" "firewall.service" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         # See: https://github.com/rancher/k3s/blob/dddbd16305284ae4bd14c0aade892412310d7edc/install.sh#L197
