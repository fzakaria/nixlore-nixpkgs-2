From: "BrinkOfBailout" <brinkofbailout@i2pmail.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Adjusted maintainer list and added empty defaults to some options
Date: Sat, 12 Nov 2022 21:28:55 +0000
Message-ID: <200941.patch.59c10f6a287a@nixpkgs.nixlore.dev>
In-Reply-To: <200941@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941/commits/59c10f6a287abc9a304c28f2b5dd1454f7e1cfdb
X-GitHub-Login: brinkofbailout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 11 ++++++++++
 .../services/web-apps/keyoxide-web.nix        | 21 +++++++++++--------
 2 files changed, 23 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b8c4f46102b1..5f4cd6760998 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15832,4 +15832,15 @@
     github = "wuyoli";
     githubId = 104238274;
   };
+  BrinkOfBailout = {
+    name = "brinkofbailout";
+    email = "brinkofbailout@i2pmail.org";
+    github = "brinkofbailout";
+    githubId = 114080831;
+    keys = [
+      {
+        fingerprint = "5EC2 19C1 9916 FC65 31A1 E660 17D4 01E2 D27C 4262";
+      }
+    ];
+  };
 }
diff --git a/nixos/modules/services/web-apps/keyoxide-web.nix b/nixos/modules/services/web-apps/keyoxide-web.nix
index d997c71f562c..0f5d694924d0 100644
--- a/nixos/modules/services/web-apps/keyoxide-web.nix
+++ b/nixos/modules/services/web-apps/keyoxide-web.nix
@@ -15,15 +15,18 @@ in {
       description = mdDoc "The domain on which the instance is hosted";
       example = "keyoxide.org";
       type = types.str;
+      default = "";
     };
     onionUrl = mkOption {
       description = mdDoc "The onion URL that points to the same instance";
       example = "keyoxide3hd2j9djj.onion";
       type = types.str;
+      default = "";
     };
     proxyHostname = mkOption {
       description = mdDoc "The hostname of the doip-proxy instance to use";
       type = types.str;
+      default = "";
     };
     profileOne = {
       name = mkOption {
@@ -93,14 +96,13 @@ in {
 
     systemd.services.keyoxide-web = {
       description = "Keyoxide Web service";
-      documentation = "https://docs.keyoxide.org/";
+      documentation = [ "https://docs.keyoxide.org/" ];
 
       wantedBy = [ "multi-user.target" ];
       requires = [ "networking.target" ];
-      after = requires;
 
       environment = {
-        PORT = cfg.port;
+        PORT = toString cfg.port;
         DOMAIN = cfg.domain;
         ONION_URL = cfg.onionUrl;
         PROXY_HOSTNAME = cfg.proxyHostname;
@@ -115,11 +117,13 @@ in {
         KX_HIGHLIGHTS_3_FINGERPRINT = cfg.profileThree.fingerprint;
       };
 
-      Restart = "on-failure";
-      User = cfg.user;
-      SyslogIdentifier = "keyoxide-web";
-      RestartSec = "10s";
-      ExecStart = "${pkgs.keyoxide-web}/bin/keyoxide-web";
+      serviceConfig = {
+        Restart = "on-failure";
+        User = cfg.user;
+        SyslogIdentifier = "keyoxide-web";
+        RestartSec = "10s";
+        ExecStart = "${pkgs.keyoxide-web}/bin/keyoxide-web";
+      };
     };
 
     users.users.${cfg.user} = {
@@ -131,6 +135,5 @@ in {
 
   };
 
-
   meta.maintainers = with maintainers; [ BrinkOfBailout ];
 }
