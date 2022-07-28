From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: allow per-vhost SSL config
Date: Thu, 28 Jul 2022 19:19:19 +0000
Message-ID: <181478.c1198539891@nixpkgs.nixlore.dev>
In-Reply-To: <181478@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478#issuecomment-1198539891
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small fix:
```
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index c1ffb15cd59..b40ce8556b9 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -325,11 +325,11 @@ let
             ssl_conf_command Options KTLS;
           ''}

-          ${optionalString (cfg.sslProtocols != null) "ssl_protocols ${cfg.sslProtocols};"}
-          ${optionalString (cfg.sslCiphers != null) "ssl_ciphers ${cfg.sslCiphers};"}
-          ${optionalString (cfg.sslDhparam != null) "ssl_dhparam ${cfg.sslDhparam};"}
+          ${optionalString (vhost.sslProtocols != null) "ssl_protocols ${vhost.sslProtocols};"}
+          ${optionalString (vhost.sslCiphers != null) "ssl_ciphers ${vhost.sslCiphers};"}
+          ${optionalString (vhost.sslDhparam != null) "ssl_dhparam ${vhost.sslDhparam};"}

-          ${optionalString (cfg.recommendedTlsSettings) recommendedTlsConfig}
+          ${optionalString (vhost.recommendedTlsSettings) recommendedTlsConfig}

           ${optionalString (hasSSL && vhost.http3) ''
 ${optionalString (hasSSL && vhost.http3) ''
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 30e22756153..63984f7f065 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -182,8 +182,8 @@ with lib;

     sslCiphers = mkOption {
       type = types.nullOr types.str;
-      # Keep in sync with https://ssl-config.mozilla.org/#server=nginx&config=intermediate
-      default = "ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384";
+      default = null;
+      example = "ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384";
       description = "Ciphers to choose from when negotiating TLS handshakes.";
     };

```
