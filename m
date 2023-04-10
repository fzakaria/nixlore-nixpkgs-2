From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sslh: fix default config
Date: Mon, 10 Apr 2023 17:20:58 +0000
Message-ID: <225602.patch.8e867969391e@nixpkgs.nixlore.dev>
In-Reply-To: <225602@nixpkgs.nixlore.dev>
References: <225602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225602/commits/8e867969391e56b1ca2164ede4408a9db8af3b2c
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sslh only warns when a config parameter does not exist or has the wrong
type so such mistakes can easily go unnoticed

Fixes https://github.com/NixOS/nixpkgs/issues/225454
---
 nixos/modules/services/networking/sslh.nix | 16 ++++++++--------
 nixos/tests/sslh.nix                       |  4 ++--
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/sslh.nix b/nixos/modules/services/networking/sslh.nix
index daf2f2f3668e..1b369b8611a3 100644
--- a/nixos/modules/services/networking/sslh.nix
+++ b/nixos/modules/services/networking/sslh.nix
@@ -6,12 +6,12 @@ let
   cfg = config.services.sslh;
   user = "sslh";
   configFile = pkgs.writeText "sslh.conf" ''
-    verbose: ${boolToString cfg.verbose};
+    ${lib.optionalString cfg.verbose "verbose: 1"}
     foreground: true;
     inetd: false;
     numeric: false;
     transparent: ${boolToString cfg.transparent};
-    timeout: "${toString cfg.timeout}";
+    timeout: ${toString cfg.timeout};
 
     listen:
     (
@@ -27,12 +27,12 @@ let
   defaultAppendConfig = ''
     protocols:
     (
-      { name: "ssh"; service: "ssh"; host: "localhost"; port: "22"; probe: "builtin"; },
-      { name: "openvpn"; host: "localhost"; port: "1194"; probe: "builtin"; },
-      { name: "xmpp"; host: "localhost"; port: "5222"; probe: "builtin"; },
-      { name: "http"; host: "localhost"; port: "80"; probe: "builtin"; },
-      { name: "tls"; host: "localhost"; port: "443"; probe: "builtin"; },
-      { name: "anyprot"; host: "localhost"; port: "443"; probe: "builtin"; }
+      { name: "ssh"; service: "ssh"; host: "localhost"; port: "22"; },
+      { name: "openvpn"; host: "localhost"; port: "1194"; },
+      { name: "xmpp"; host: "localhost"; port: "5222"; },
+      { name: "http"; host: "localhost"; port: "80"; },
+      { name: "tls"; host: "localhost"; port: "443"; },
+      { name: "anyprot"; host: "localhost"; port: "443"; }
     );
   '';
 in
diff --git a/nixos/tests/sslh.nix b/nixos/tests/sslh.nix
index 17094606e8e6..964343a708e1 100644
--- a/nixos/tests/sslh.nix
+++ b/nixos/tests/sslh.nix
@@ -21,8 +21,8 @@ import ./make-test-python.nix {
         appendConfig = ''
           protocols:
           (
-            { name: "ssh"; service: "ssh"; host: "localhost"; port: "22"; probe: "builtin"; },
-            { name: "http"; host: "localhost"; port: "80"; probe: "builtin"; },
+            { name: "ssh"; service: "ssh"; host: "localhost"; port: "22"; },
+            { name: "http"; host: "localhost"; port: "80"; },
           );
         '';
       };
