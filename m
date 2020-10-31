From: "Pacman99" <pachum99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jitsi-meet: add nat configuration in the documentation The localAddress and publicAddress configuration is required when jitsi meet is run behind a NAT. This adds example nat settings to the second example in the jitsi meet doc.
Date: Sat, 31 Oct 2020 02:13:20 +0000
Message-ID: <102205.patch.8633fc976b12@nixpkgs.nixlore.dev>
In-Reply-To: <102205@nixpkgs.nixlore.dev>
References: <102205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102205/commits/8633fc976b12f4f961c09b7397f1c98de8ee570a
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/jitsi-meet.xml | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/jitsi-meet.xml b/nixos/modules/services/web-apps/jitsi-meet.xml
index 97373bc6d9a8..55f0681caeaf 100644
--- a/nixos/modules/services/web-apps/jitsi-meet.xml
+++ b/nixos/modules/services/web-apps/jitsi-meet.xml
@@ -44,7 +44,14 @@
       SHOW_WATERMARK_FOR_GUESTS = false;
     };
   };
-  <link linkend="opt-services.jitsi-videobridge.openFirewall">services.jitsi-videobridge.openFirewall</link> = true;
+  services.jitsi-videobridge = {
+    <link linkend="opt-services.jitsi-videobridge.openFirewall">openFirewall</link> = true;
+    # The following is necessary if the server is behind a NAT
+    nat = {
+      <link linkend="opt-services.jitsi-videobridge.nat.localAddress">localAddress</link> = "192.168.0.23";
+      <link linkend="opt-services.jitsi-videobridge.nat.publicAddress">publicAddress</link> = "1.1.1.1";
+    };
+  };
   <link linkend="opt-networking.firewall.allowedTCPPorts">networking.firewall.allowedTCPPorts</link> = [ 80 443 ];
   <link linkend="opt-security.acme.email">security.acme.email</link> = "me@example.com";
   <link linkend="opt-security.acme.acceptTerms">security.acme.acceptTerms</link> = true;
