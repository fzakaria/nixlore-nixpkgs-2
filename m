From: "tshaynik" <tshaynik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs: jitsi-meet must set host name and domain
Date: Mon, 13 Sep 2021 19:53:19 +0000
Message-ID: <137684.patch.d4f797e97c37@nixpkgs.nixlore.dev>
In-Reply-To: <137684@nixpkgs.nixlore.dev>
References: <137684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137684/commits/d4f797e97c37a280c5433d11a0ef723fa3c20bb5
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the networking.hostName and networking.domain to the minimal
configuration examples in the docs for Jitsi Meet. if
`services.jitsi-meet.hostName` does not correspond with the fully
qualified domain name of the server, jitsi-meet crashes.
---
 nixos/modules/services/web-apps/jitsi-meet.xml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.xml b/nixos/modules/services/web-apps/jitsi-meet.xml
index 97373bc6d9a8..cf86cd28ef0a 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.xml
+++ b/nixos/modules/services/web-apps/jitsi-meet.xml
@@ -19,6 +19,8 @@
     <link linkend="opt-services.jitsi-meet.enable">hostName</link> = "jitsi.example.com";
   };
   <link linkend="opt-services.jitsi-videobridge.openFirewall">services.jitsi-videobridge.openFirewall</link> = true;
+  <link linkend="opt-networking.hostName">networking.hostName</link> = "jitsi";
+  <link linkend="opt-networking.domain">networking.domain</link> = "example.com";
   <link linkend="opt-networking.firewall.allowedTCPPorts">networking.firewall.allowedTCPPorts</link> = [ 80 443 ];
   <link linkend="opt-security.acme.email">security.acme.email</link> = "me@example.com";
   <link linkend="opt-security.acme.acceptTerms">security.acme.acceptTerms</link> = true;
@@ -45,6 +47,8 @@
     };
   };
   <link linkend="opt-services.jitsi-videobridge.openFirewall">services.jitsi-videobridge.openFirewall</link> = true;
+  <link linkend="opt-networking.hostName">networking.hostName</link> = "jitsi";
+  <link linkend="opt-networking.domain">networking.domain</link> = "example.com";
   <link linkend="opt-networking.firewall.allowedTCPPorts">networking.firewall.allowedTCPPorts</link> = [ 80 443 ];
   <link linkend="opt-security.acme.email">security.acme.email</link> = "me@example.com";
   <link linkend="opt-security.acme.acceptTerms">security.acme.acceptTerms</link> = true;
