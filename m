From: "xeals" <dev@xeal.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/portunus: fix specification of client secret
Date: Sat, 27 Aug 2022 07:53:37 +0000
Message-ID: <188464.patch.836505dee4a2@nixpkgs.nixlore.dev>
In-Reply-To: <188464@nixpkgs.nixlore.dev>
References: <188464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188464/commits/836505dee4a27ce850cfff33ac083b6d1ad70503
X-GitHub-Login: xeals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Environment variables are only expanded in *Env variables.

Ref dexidp/dex#1664
---
 nixos/modules/services/misc/portunus.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
index afe145d7cc63..70a8e5602622 100644
--- a/nixos/modules/services/misc/portunus.nix
+++ b/nixos/modules/services/misc/portunus.nix
@@ -214,7 +214,7 @@ in
           inherit (client) id;
           redirectURIs = [ client.callbackURL ];
           name = "OIDC for ${client.id}";
-          secret = "$DEX_CLIENT_${client.id}";
+          secretEnv = "DEX_CLIENT_${client.id}";
         });
       };
     };
