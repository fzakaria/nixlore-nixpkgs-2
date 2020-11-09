From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/k3s: Add dependency on firewall.service
Date: Mon, 09 Nov 2020 19:30:26 +0000
Message-ID: <103228.patch.acb845dd1137@nixpkgs.nixlore.dev>
In-Reply-To: <103228@nixpkgs.nixlore.dev>
References: <103228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103228/commits/acb845dd1137228eee76f9486796aebda832c3b5
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/k3s/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
index fe9f43f64262..23cd01690314 100644
--- a/nixos/modules/services/cluster/k3s/default.nix
+++ b/nixos/modules/services/cluster/k3s/default.nix
@@ -78,8 +78,8 @@ in
 
     systemd.services.k3s = {
       description = "k3s service";
-      after = if cfg.docker then "docker.service" else "network-online.service";
-      wants = "network-online.service";
+      after = [ "network-online.service" "firewall.service" ] ++ (if cfg.docker then [ "docker.service" ] else []);
+      wants = [ "network-online.service" "firewall.service" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         # See: https://github.com/rancher/k3s/blob/dddbd16305284ae4bd14c0aade892412310d7edc/install.sh#L197
