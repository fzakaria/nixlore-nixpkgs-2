From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] nixos/services/networking/v2ray: use writeTextFile derivationArgs.installCheckPhase
Date: Wed, 12 Jul 2023 08:12:16 +0000
Message-ID: <243023.patch.94dea7114583@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023/commits/94dea71145834d630a3db3ddffab789bcbc675c1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/v2ray.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/v2ray.nix b/nixos/modules/services/networking/v2ray.nix
index 2ee931177b69..854c549679a5 100644
--- a/nixos/modules/services/networking/v2ray.nix
+++ b/nixos/modules/services/networking/v2ray.nix
@@ -63,7 +63,7 @@ with lib;
       else pkgs.writeTextFile {
         name = "v2ray.json";
         text = builtins.toJSON cfg.config;
-        checkPhase = ''
+        derivationArgs.installCheckPhase = ''
           ${cfg.package}/bin/v2ray test -c $out
         '';
       };
