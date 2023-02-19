From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: enable dns in default bridge
Date: Sun, 19 Feb 2023 20:46:01 +0000
Message-ID: <217225.patch.0eba8dafc650@nixpkgs.nixlore.dev>
In-Reply-To: <217225@nixpkgs.nixlore.dev>
References: <217225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217225/commits/0eba8dafc650d64b624ea130fd2b4187839d0579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

motivation: have reasonable defaults people can work with and don't need to research a lot first on how to get dns working
---
 nixos/modules/virtualisation/podman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index baca48305188..664fde43c97f 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -157,7 +157,7 @@ in
       # https://github.com/containers/podman/blob/097cc6eb6dd8e598c0e8676d21267b4edb11e144/docs/tutorials/basic_networking.md#default-network
       environment.etc."containers/networks/podman.json" = lib.mkIf (cfg.defaultNetwork.settings != { }) {
         source = json.generate "podman.json" ({
-          dns_enabled = false;
+          dns_enabled = true;
           driver = "bridge";
           id = "0000000000000000000000000000000000000000000000000000000000000000";
           internal = false;
