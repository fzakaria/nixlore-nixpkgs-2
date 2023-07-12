From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] nixos/services/networking/xray: use writeTextFile derivationArgs.installCheckPhase
Date: Wed, 12 Jul 2023 08:12:14 +0000
Message-ID: <243023.patch.9fdb855d2188@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023/commits/9fdb855d218879398c564d302efb1590f124c778
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xray.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
index 40a154d8d030..d4ae4c214b0a 100644
--- a/nixos/modules/services/networking/xray.nix
+++ b/nixos/modules/services/networking/xray.nix
@@ -63,7 +63,7 @@ with lib;
       else pkgs.writeTextFile {
         name = "xray.json";
         text = builtins.toJSON cfg.settings;
-        checkPhase = ''
+        derivationArgs.installCheckPhase = ''
           ${cfg.package}/bin/xray -test -config $out
         '';
       };
