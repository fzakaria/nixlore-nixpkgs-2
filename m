From: "mohe2015" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/httpd: respect hostName when provisioning certificates
Date: Tue, 01 Sep 2020 20:25:39 +0000
Message-ID: <96923.patch.d2d883bfd9d9@nixpkgs.nixlore.dev>
In-Reply-To: <96923@nixpkgs.nixlore.dev>
References: <96923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96923/commits/d2d883bfd9d94c6745a1f54a5c2e456d533762ad
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-servers/apache-httpd/default.nix        | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index fc4c2945394c..493d51ebabeb 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -647,14 +647,15 @@ in
       wwwrun.gid = config.ids.gids.wwwrun;
     };
 
-    security.acme.certs = mapAttrs (name: hostOpts: {
-      user = cfg.user;
-      group = mkDefault cfg.group;
-      email = if hostOpts.adminAddr != null then hostOpts.adminAddr else cfg.adminAddr;
-      webroot = hostOpts.acmeRoot;
-      extraDomains = genAttrs hostOpts.serverAliases (alias: null);
-      postRun = "systemctl reload httpd.service";
-    }) (filterAttrs (name: hostOpts: hostOpts.enableACME) cfg.virtualHosts);
+    security.acme.certs = mapAttrs' (name: hostOpts: (
+      nameValuePair hostOpts.hostName {
+        user = cfg.user;
+        group = mkDefault cfg.group;
+        email = if hostOpts.adminAddr != null then hostOpts.adminAddr else cfg.adminAddr;
+        webroot = hostOpts.acmeRoot;
+        extraDomains = genAttrs hostOpts.serverAliases (alias: null);
+        postRun = "systemctl reload httpd.service";
+      })) (filterAttrs (name: hostOpts: hostOpts.enableACME) cfg.virtualHosts);
 
     environment.systemPackages = [
       apachectl
