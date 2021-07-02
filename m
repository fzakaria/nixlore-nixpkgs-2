From: "Ansho Rei" <anshorei@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zeronet: fix settings option
Date: Fri, 02 Jul 2021 10:54:36 +0000
Message-ID: <128976.patch.dffd88e51600@nixpkgs.nixlore.dev>
In-Reply-To: <128976@nixpkgs.nixlore.dev>
References: <128976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128976/commits/dffd88e5160038a2881c656b566745c2945d518d
X-GitHub-Login: Anshorei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zeronet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
index f354a9d42c79..93693ae4f96b 100644
--- a/nixos/modules/services/networking/zeronet.nix
+++ b/nixos/modules/services/networking/zeronet.nix
@@ -20,7 +20,7 @@ in with lib; {
     enable = mkEnableOption "zeronet";
 
     settings = mkOption {
-      type = with types; attrsOf (oneOf [ str int bool (listOf str) ]);
+      type = with types; attrsOf (attrsOf (oneOf [ str int bool (listOf str) ]));
       default = {};
       example = literalExample "global.tor = enable;";
 
