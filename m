From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tmate-ssh-server: use optionals
Date: Wed, 21 Sep 2022 15:57:33 +0000
Message-ID: <192270.patch.3ded2110c110@nixpkgs.nixlore.dev>
In-Reply-To: <192270@nixpkgs.nixlore.dev>
References: <192270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192270/commits/3ded2110c1106aba406a491e4e7cb4de68791558
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aaron Andersen <aaron@fosslib.net>
---
 nixos/modules/services/networking/tmate-ssh-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/tmate-ssh-server.nix b/nixos/modules/services/networking/tmate-ssh-server.nix
index 1707b18cb591..1b8f6662ef4c 100644
--- a/nixos/modules/services/networking/tmate-ssh-server.nix
+++ b/nixos/modules/services/networking/tmate-ssh-server.nix
@@ -62,7 +62,7 @@ in
 
   config = mkIf cfg.enable {
 
-    networking.firewall.allowedTCPPorts = if cfg.openFirewall then [ cfg.port ] else [ ];
+    networking.firewall.allowedTCPPorts = optionals cfg.openFirewall [ cfg.port ];
 
     services.tmate-ssh-server = {
       advertisedPort = mkDefault cfg.port;
