From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/jicofo: use sip-communicator.properties for previous cmdline args
Date: Mon, 26 Dec 2022 23:54:38 +0000
Message-ID: <207886.patch.01b4a5d45773@nixpkgs.nixlore.dev>
In-Reply-To: <207886@nixpkgs.nixlore.dev>
References: <207886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207886/commits/01b4a5d4577345d9483627d5c98e3148e5e0e4b2
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/jicofo.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/jicofo.nix b/nixos/modules/services/networking/jicofo.nix
index 01a7cfe7ed9b..2169c0bc5761 100644
--- a/nixos/modules/services/networking/jicofo.nix
+++ b/nixos/modules/services/networking/jicofo.nix
@@ -82,10 +82,6 @@ in
   };
 
   config = mkIf cfg.enable {
-    services.jicofo.config = mapAttrs (_: v: mkDefault v) {
-      "org.jitsi.jicofo.BRIDGE_MUC" = cfg.bridgeMuc;
-    };
-
     users.groups.jitsi-meet = {};
 
     systemd.services.jicofo = let
@@ -93,10 +89,6 @@ in
         "-Dnet.java.sip.communicator.SC_HOME_DIR_LOCATION" = "/etc/jitsi";
         "-Dnet.java.sip.communicator.SC_HOME_DIR_NAME" = "jicofo";
         "-Djava.util.logging.config.file" = "/etc/jitsi/jicofo/logging.properties";
-        "-Dorg.jitsi.jicofo.XMPP_DOMAIN" = cfg.xmppHost;
-        "-Dorg.jitsi.jicofo.HOSTNAME" = if cfg.xmppDomain == null then cfg.xmppHost else cfg.xmppDomain;
-        "-Dorg.jitsi.jicofo.FOCUS_USER_DOMAIN" = cfg.userDomain;
-        "-Dorg.jitsi.jicofo.FOCUS_USER_NAME" = cfg.userName;
       };
     in
     {
@@ -139,9 +131,17 @@ in
       };
     };
 
-    environment.etc."jitsi/jicofo/sip-communicator.properties".source =
+    environment.etc."jitsi/jicofo/sip-communicator.properties".source = let
+      renderedConfig = {
+        "org.jitsi.jicofo.BRIDGE_MUC" = cfg.bridgeMuc;
+        "org.jitsi.jicofo.FOCUS_USER_DOMAIN" = cfg.userDomain;
+        "org.jitsi.jicofo.FOCUS_USER_NAME" = cfg.userName;
+        "org.jitsi.jicofo.XMPP_DOMAIN" = cfg.xmppHost;
+        "org.jitsi.jicofo.HOSTNAME" = if cfg.xmppDomain == null then cfg.xmppHost else cfg.xmppDomain;
+      } // cfg.config;
+      in
       pkgs.writeText "sip-communicator.properties" (
-        generators.toKeyValue {} cfg.config
+        generators.toKeyValue {} renderedConfig
       );
     environment.etc."jitsi/jicofo/logging.properties".source =
       mkDefault "${pkgs.jicofo}/etc/jitsi/jicofo/logging.properties-journal";
