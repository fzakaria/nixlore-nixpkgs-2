From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/nginx: Allow clientMaxBodySize on location blocks
Date: Sun, 26 Dec 2021 00:33:10 +0000
Message-ID: <152160.patch.753a83f7cd25@nixpkgs.nixlore.dev>
In-Reply-To: <152160@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160/commits/753a83f7cd2517d0012f0463e3c5bb98b2991356
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix        | 1 +
 .../modules/services/web-servers/nginx/location-options.nix | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index e046c28dd6bb..38138f17bad0 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -352,6 +352,7 @@ let
       ${optionalString (config.root != null) "root ${config.root};"}
       ${optionalString (config.alias != null) "alias ${config.alias};"}
       ${optionalString (config.return != null) "return ${config.return};"}
+      ${optionalString (config.clientMaxBodySize != null) "client_max_body_size ${config.clientMaxBodySize};"}
       ${config.extraConfig}
       ${optionalString (config.proxyPass != null && cfg.recommendedProxySettings) "include ${recommendedProxyConfig};"}
       ${mkBasicAuth "sublocation" config}
diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
index 6fd00b386974..6dcec9793738 100644
--- a/nixos/modules/services/web-servers/nginx/location-options.nix
+++ b/nixos/modules/services/web-servers/nginx/location-options.nix
@@ -128,5 +128,11 @@ with lib;
         a greater priority.
       '';
     };
+
+    clientMaxBodySize = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = "Set nginx location block client_max_body_size.";
+    };
   };
 }
