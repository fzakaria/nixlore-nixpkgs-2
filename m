From: =?utf-8?q?Milan_P=C3=A4ssler?= <mil@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nixos/jitsi-meet: enableACME by default
Date: Mon, 06 Jul 2020 15:24:04 +0000
Message-ID: <92468.patch.dcc12e4df648@nixpkgs.nixlore.dev>
In-Reply-To: <92468@nixpkgs.nixlore.dev>
References: <92468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92468/commits/dcc12e4df64827133fba2996febc03a6ddd0fcda
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/jitsi-meet.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
index 569901a869b9..d2cdbdc8ba1b 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.nix
+++ b/nixos/modules/services/web-apps/jitsi-meet.nix
@@ -135,15 +135,11 @@ in
       description = ''
         Whether to enable nginx virtual host that will serve the javascript application and act as
         a proxy for the XMPP server. Further nginx configuration can be done by adapting
-        <option>services.nginx.virtualHosts.&lt;hostName&gt;</option>. It is highly recommended to
-        enable the <option>enableACME</option> and <option>forceSSL</option> options:
-
-        <programlisting>
-        services.nginx.virtualHosts.''${config.services.jitsi-meet.hostName} = {
-          enableACME = true;
-          forceSSL = true;
-        };
-        </programlisting>
+        <option>services.nginx.virtualHosts.&lt;hostName&gt;</option>.
+        When this is enabled, ACME will be used to retrieve a TLS certificate by default. To disable
+        this, set the <option>services.nginx.virtualHosts.&lt;hostName&gt;.enableACME</option> to
+        <literal>false</literal> and if appropriate do the same for
+        <option>services.nginx.virtualHosts.&lt;hostName&gt;.forceSSL</option>.
       '';
     };
 
@@ -278,6 +274,8 @@ in
     services.nginx = mkIf cfg.nginx.enable {
       enable = mkDefault true;
       virtualHosts.${cfg.hostName} = {
+        enableACME = mkDefault true;
+        forceSSL = mkDefault true;
         root = pkgs.jitsi-meet;
         locations."~ ^/([a-zA-Z0-9=\\?]+)$" = {
           extraConfig = ''
