From: "Michael Maclean" <michael@mgdm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/nginx: Only send one set of HTTP/3 headers
Date: Wed, 16 Mar 2022 21:36:30 +0000
Message-ID: <164500.patch.228001d2c142@nixpkgs.nixlore.dev>
In-Reply-To: <164500@nixpkgs.nixlore.dev>
References: <164500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164500/commits/228001d2c142a2887b61be42288807bfe455e58d
X-GitHub-Login: mgdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index e046c28dd6bb..4fa24f6b46be 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -264,11 +264,14 @@ let
           + (if ssl && vhost.http3 then ''
           # UDP listener for **QUIC+HTTP/3
           listen ${addr}:${toString port} http3 reuseport;
+          '' else "");
+
+        advertiseHttp3 = optionalString (hasSSL && vhost.http3) ''
           # Advertise that HTTP/3 is available
           add_header Alt-Svc 'h3=":443"';
           # Sent when QUIC was used
           add_header QUIC-Status $quic;
-          '' else "");
+        '';
 
         redirectListen = filter (x: !x.ssl) defaultListen;
 
@@ -301,6 +304,7 @@ let
 
         server {
           ${concatMapStringsSep "\n" listenString hostListen}
+          ${advertiseHttp3}
           server_name ${vhost.serverName} ${concatStringsSep " " vhost.serverAliases};
           ${acmeLocation}
           ${optionalString (vhost.root != null) "root ${vhost.root};"}
