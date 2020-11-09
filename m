From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/k3s: Use `optional` for more idiomatic code
Date: Mon, 09 Nov 2020 19:30:27 +0000
Message-ID: <103228.patch.4db9d279c4d7@nixpkgs.nixlore.dev>
In-Reply-To: <103228@nixpkgs.nixlore.dev>
References: <103228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103228/commits/4db9d279c4d76309b080e6f4731cc1c480845e82
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/k3s/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
index 23cd01690314..28805fd30049 100644
--- a/nixos/modules/services/cluster/k3s/default.nix
+++ b/nixos/modules/services/cluster/k3s/default.nix
@@ -78,7 +78,7 @@ in
 
     systemd.services.k3s = {
       description = "k3s service";
-      after = [ "network-online.service" "firewall.service" ] ++ (if cfg.docker then [ "docker.service" ] else []);
+      after = [ "network-online.service" "firewall.service" ] ++ (optional cfg.docker "docker.service");
       wants = [ "network-online.service" "firewall.service" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
