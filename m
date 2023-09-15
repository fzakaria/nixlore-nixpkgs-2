From: "Eike Frost" <ei@kefro.st>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tlp fix NetworkManager RDW dispatcher script location
Date: Fri, 15 Sep 2023 22:40:01 +0000
Message-ID: <255377.patch.204a6f2ab1fc@nixpkgs.nixlore.dev>
In-Reply-To: <255377@nixpkgs.nixlore.dev>
References: <255377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255377/commits/204a6f2ab1fcf4632434eab8e1783f4180490a4e
X-GitHub-Login: eikef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/tlp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
index d2cc7c661c69..cad510e571cb 100644
--- a/nixos/modules/services/hardware/tlp.nix
+++ b/nixos/modules/services/hardware/tlp.nix
@@ -65,7 +65,7 @@ in
       "tlp.conf".text = (mkTlpConfig cfg.settings) + cfg.extraConfig;
     } // optionalAttrs enableRDW {
       "NetworkManager/dispatcher.d/99tlp-rdw-nm".source =
-        "${tlp}/etc/NetworkManager/dispatcher.d/99tlp-rdw-nm";
+        "${tlp}/usr/lib/NetworkManager/dispatcher.d/99tlp-rdw-nm";
     };
 
     environment.systemPackages = [ tlp ];
