From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] nixos/services/web-apps/dokuwiki: use writeTextFile derivationArgs.installCheckPhase
Date: Wed, 12 Jul 2023 08:12:12 +0000
Message-ID: <243023.patch.01a7ccef36bf@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023/commits/01a7ccef36bf54a036469523a531dceaeb2cfa03
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/dokuwiki.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
index c5ea809c8d59..2f4c5326c1d4 100644
--- a/nixos/modules/services/web-apps/dokuwiki.nix
+++ b/nixos/modules/services/web-apps/dokuwiki.nix
@@ -37,7 +37,7 @@ let
   writePhpFile = name: text: pkgs.writeTextFile {
     inherit name;
     text = "<?php\n${text}";
-    checkPhase = "${pkgs.php81}/bin/php --syntax-check $target";
+    derivationArgs.installCheckPhase = "${pkgs.php81}/bin/php --syntax-check $target";
   };
 
   mkPhpValue = v: let
