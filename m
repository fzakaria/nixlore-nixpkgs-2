From: "Ankit Pandey" <anpandey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/znc: Doc fix about `services.znc.config`
Date: Sat, 03 Dec 2022 20:02:33 +0000
Message-ID: <204342.patch.4fed4b8da8e9@nixpkgs.nixlore.dev>
In-Reply-To: <204342@nixpkgs.nixlore.dev>
References: <204342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204342/commits/4fed4b8da8e91c01a9d28e9d3b936c16dd098a4f
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to disable `services.znc.mutable` to make changes apply even
after the first deploy, not enable it (it's already enabled by default).
---
 nixos/modules/services/networking/znc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
index 2befab373ba0..d3ba4a524197 100644
--- a/nixos/modules/services/networking/znc/default.nix
+++ b/nixos/modules/services/networking/znc/default.nix
@@ -169,7 +169,7 @@ in
           gracefully be applied to this option.
 
           If you intend to update the configuration through this option, be sure
-          to enable {option}`services.znc.mutable`, otherwise none of the
+          to disable {option}`services.znc.mutable`, otherwise none of the
           changes here will be applied after the initial deploy.
         '';
       };
