From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/nginx: allow per-vhost SSL config
Date: Thu, 14 Jul 2022 13:26:57 +0000
Message-ID: <181478.patch.e13ca64db188@nixpkgs.nixlore.dev>
In-Reply-To: <181478@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478/commits/e13ca64db1885c2257070d07cdba080ac8a270d3
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Roman Volosatovs <rvolosatovs@riseup.net>
---
 .../from_md/release-notes/rl-2211.section.xml | 10 +++++
 .../manual/release-notes/rl-2211.section.md   |  2 +
 .../services/web-servers/nginx/default.nix    | 38 +++++++++++--------
 .../web-servers/nginx/vhost-options.nix       | 27 +++++++++++++
 4 files changed, 62 insertions(+), 15 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index f525e6a7fc4d..f737b496136d 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -512,6 +512,16 @@
           grants access to the hardware.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>services.nginx.virtualHosts.&lt;name&gt;</literal>
+          now supports <literal>sslCiphers</literal>,
+          <literal>sslProtocols</literal> (nullable),
+          <literal>sslDhparam</literal> and
+          <literal>recommendedTlsSettings</literal>, same as
+          <literal>services.nginx</literal>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           There is a new module for the <literal>thunar</literal>
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index f0a0a026d8aa..5ea57ef18d27 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -173,6 +173,8 @@ Use `configure.packages` instead.
 
 - There is a new module for AMD SEV CPU functionality, which grants access to the hardware.
 
+- `services.nginx.virtualHosts.<name>` now supports `sslCiphers`, `sslProtocols` (nullable), `sslDhparam` and `recommendedTlsSettings`, same as `services.nginx`.
+
 - There is a new module for the `thunar` program (the Xfce file manager), which depends on the `xfconf` dbus service, and also has a dbus service and a systemd unit. The option `services.xserver.desktopManager.xfce.thunarPlugins` has been renamed to `programs.thunar.plugins`, and in a future release it may be removed.
 
 - There is a new module for the `xfconf` program (the Xfce configuration storage system), which has a dbus service.
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 0c4b2246a1b2..e58609c7b1f4 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -65,6 +65,22 @@ let
     proxy_set_header        X-Forwarded-Server $host;
   '';
 
+  recommendedTlsConfig = ''
+    # Keep in sync with https://ssl-config.mozilla.org/#server=nginx&config=intermediate
+
+    ssl_session_timeout 1d;
+    ssl_session_cache shared:SSL:10m;
+    # Breaks forward secrecy: https://github.com/mozilla/server-side-tls/issues/135
+    ssl_session_tickets off;
+    # We don't enable insecure ciphers by default, so this allows
+    # clients to pick the most performant, per https://github.com/mozilla/server-side-tls/issues/260
+    ssl_prefer_server_ciphers off;
+
+    # OCSP stapling
+    ssl_stapling on;
+    ssl_stapling_verify on;
+  '';
+
   upstreamConfig = toString (flip mapAttrsToList cfg.upstreams (name: upstream: ''
     upstream ${name} {
       ${toString (flip mapAttrsToList upstream.servers (name: server: ''
@@ -124,21 +140,7 @@ let
       ${optionalString (cfg.sslCiphers != null) "ssl_ciphers ${cfg.sslCiphers};"}
       ${optionalString (cfg.sslDhparam != null) "ssl_dhparam ${cfg.sslDhparam};"}
 
-      ${optionalString (cfg.recommendedTlsSettings) ''
-        # Keep in sync with https://ssl-config.mozilla.org/#server=nginx&config=intermediate
-
-        ssl_session_timeout 1d;
-        ssl_session_cache shared:SSL:10m;
-        # Breaks forward secrecy: https://github.com/mozilla/server-side-tls/issues/135
-        ssl_session_tickets off;
-        # We don't enable insecure ciphers by default, so this allows
-        # clients to pick the most performant, per https://github.com/mozilla/server-side-tls/issues/260
-        ssl_prefer_server_ciphers off;
-
-        # OCSP stapling
-        ssl_stapling on;
-        ssl_stapling_verify on;
-      ''}
+      ${optionalString (cfg.recommendedTlsSettings) recommendedTlsConfig}
 
       ${optionalString (cfg.recommendedGzipSettings) ''
         gzip on;
@@ -323,6 +325,12 @@ let
             ssl_conf_command Options KTLS;
           ''}
 
+          ${optionalString (vhost.sslProtocols != null) "ssl_protocols ${vhost.sslProtocols};"}
+          ${optionalString (vhost.sslCiphers != null) "ssl_ciphers ${vhost.sslCiphers};"}
+          ${optionalString (vhost.sslDhparam != null) "ssl_dhparam ${vhost.sslDhparam};"}
+
+          ${optionalString (vhost.recommendedTlsSettings) recommendedTlsConfig}
+
           ${optionalString (hasSSL && vhost.http3) ''
             # Advertise that HTTP/3 is available
             add_header Alt-Svc 'h3=":443"; ma=86400' always;
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 96006f88758e..0c3f2e5f24a2 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -180,6 +180,33 @@ with lib;
       description = lib.mdDoc "Path to root SSL certificate for stapling and client certificates.";
     };
 
+    sslCiphers = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305:DHE-RSA-AES128-GCM-SHA256:DHE-RSA-AES256-GCM-SHA384";
+      description = lib.mdDoc "Ciphers to choose from when negotiating TLS handshakes.";
+    };
+
+    sslProtocols = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "TLSv1 TLSv1.1 TLSv1.2 TLSv1.3";
+      description = lib.mdDoc "Allowed TLS protocol versions.";
+    };
+
+    sslDhparam = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/path/to/dhparams.pem";
+      description = lib.mdDoc "Path to DH parameters file.";
+    };
+
+    recommendedTlsSettings = mkOption {
+      default = false;
+      type = types.bool;
+      description = lib.mdDoc "Enable recommended TLS settings.";
+    };
+
     http2 = mkOption {
       type = types.bool;
       default = true;
