From: "Krzysztof Nazarewski" <gpg@kdn.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kibana: fix undefined variable
Date: Wed, 26 Jul 2023 11:06:41 +0000
Message-ID: <245521.patch.620870e9076c@nixpkgs.nixlore.dev>
In-Reply-To: <245521@nixpkgs.nixlore.dev>
References: <245521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245521/commits/620870e9076c66f05b719c710ae730b11bc7edea
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure why it ever passed
---
 nixos/modules/services/search/kibana.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/search/kibana.nix b/nixos/modules/services/search/kibana.nix
index a5e132d5c38d..26c8d1c4f67e 100644
--- a/nixos/modules/services/search/kibana.nix
+++ b/nixos/modules/services/search/kibana.nix
@@ -130,9 +130,9 @@ in {
 
           This defaults to the singleton list [ca] when the {option}`ca` option is defined.
         '';
-        default = lib.optional (cfg.elasticsearch.ca != null) ca;
+        default = lib.optional (cfg.elasticsearch.ca != null) cfg.elasticsearch.ca;
         defaultText = literalExpression ''
-          lib.optional (config.${opt.elasticsearch.ca} != null) ca
+          lib.optional (config.${opt.elasticsearch.ca} != null) cfg.elasticsearch.ca
         '';
         type = types.listOf types.path;
       };
