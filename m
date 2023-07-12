From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] nixos/services/search/backup/btrbk: use writeTextFile derivationArgs.installCheckPhase
Date: Wed, 12 Jul 2023 08:12:22 +0000
Message-ID: <243023.patch.e87d0b888942@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023/commits/e87d0b8889427555b2fd08ed4a3e55d5b533606a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/btrbk.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
index 06ca4236eaf2..44d0adceb910 100644
--- a/nixos/modules/services/backup/btrbk.nix
+++ b/nixos/modules/services/backup/btrbk.nix
@@ -73,7 +73,7 @@ let
   mkConfigFile = name: settings: pkgs.writeTextFile {
     name = "btrbk-${name}.conf";
     text = genConfig' (addDefaults settings);
-    checkPhase = ''
+    derivationArgs.installCheckPhase = ''
       set +e
       ${pkgs.btrbk}/bin/btrbk -c $out dryrun
       # According to btrbk(1), exit status 2 means parse error
