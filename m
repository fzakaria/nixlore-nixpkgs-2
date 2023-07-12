From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] nixos/services/networking/bird: use writeTextFile derivationArgs.installCheckPhase
Date: Wed, 12 Jul 2023 08:12:17 +0000
Message-ID: <243023.patch.b512e76fd228@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023/commits/b512e76fd228f554f229756365bc872b304c25de
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bird.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/bird.nix b/nixos/modules/services/networking/bird.nix
index 01a5a48f1ed5..f1ee7373d8db 100644
--- a/nixos/modules/services/networking/bird.nix
+++ b/nixos/modules/services/networking/bird.nix
@@ -65,7 +65,7 @@ in
     environment.etc."bird/bird2.conf".source = pkgs.writeTextFile {
       name = "bird2";
       text = cfg.config;
-      checkPhase = optionalString cfg.checkConfig ''
+      derivationArgs.installCheckPhase = optionalString cfg.checkConfig ''
         ln -s $out bird2.conf
         ${cfg.preCheckConfig}
         ${pkgs.buildPackages.bird}/bin/bird -d -p -c bird2.conf
