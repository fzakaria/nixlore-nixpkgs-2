From: "Anthony Carrico" <acarrico@memebeam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Configures Portunus to listen only on the IPv6 loopback address.
Date: Fri, 17 Mar 2023 16:02:50 +0000
Message-ID: <221685.patch.ff1aa31baedf@nixpkgs.nixlore.dev>
In-Reply-To: <221685@nixpkgs.nixlore.dev>
References: <221685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221685/commits/ff1aa31baedfdc2bae69fa1183e0e171f4cf66a1
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/221678
---
 nixos/modules/services/misc/portunus.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
index f60cbe347713..447ee3b2993a 100644
--- a/nixos/modules/services/misc/portunus.nix
+++ b/nixos/modules/services/misc/portunus.nix
@@ -22,7 +22,7 @@ in
       description = lib.mdDoc ''
         Port where the Portunus webserver should listen on.
 
-        This must be put behind a TLS-capable reverse proxy because Portunus only listens on localhost.
+        This must be put behind a TLS-capable reverse proxy because Portunus is only configured to listen on ::1, the IPv6 loopback address.
       '';
     };
 
@@ -238,7 +238,7 @@ in
           PORTUNUS_SERVER_BINARY = "${cfg.package}/bin/portunus-server";
           PORTUNUS_SERVER_GROUP = cfg.group;
           PORTUNUS_SERVER_USER = cfg.user;
-          PORTUNUS_SERVER_HTTP_LISTEN = "[::]:${toString cfg.port}";
+          PORTUNUS_SERVER_HTTP_LISTEN = "[::1]:${toString cfg.port}";
           PORTUNUS_SERVER_STATE_DIR = cfg.stateDir;
           PORTUNUS_SLAPD_BINARY = "${cfg.ldap.package}/libexec/slapd";
           PORTUNUS_SLAPD_GROUP = cfg.ldap.group;
