From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unbound: add couple of options
Date: Sat, 29 Aug 2020 19:25:10 +0000
Message-ID: <96631.patch.b87b4254a0b4@nixpkgs.nixlore.dev>
In-Reply-To: <96631@nixpkgs.nixlore.dev>
References: <96631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96631/commits/b87b4254a0b4c4e16190dc5802f1edd306daa501
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 * forwardOverTLS. To forward DNS queries over TLS
 * includeFile. To include configuration from other file
---
 nixos/modules/services/networking/unbound.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index baed83591e1e..91ec149fce84 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -22,6 +22,7 @@ let
       forward-zone:
         name: .
     '' +
+    optionalString (cfg.forwardOverTLS) "    forward-tls-upstream: yes\n" +
     concatMapStringsSep "\n" (x: "    forward-addr: ${x}") cfg.forwardAddresses;
 
   rootTrustAnchorFile = "${stateDir}/root.key";
@@ -29,15 +30,20 @@ let
   trustAnchor = optionalString cfg.enableRootTrustAnchor
     "auto-trust-anchor-file: ${rootTrustAnchorFile}";
 
+  includeFile = optionalString (cfg.includeFile != "")
+    "include: \"${cfg.includeFile}\"";
+
   confFile = pkgs.writeText "unbound.conf" ''
     server:
       directory: "${stateDir}"
       username: unbound
       chroot: "${stateDir}"
       pidfile: ""
+      tls-cert-bundle: "ca-bundle.crt"
       ${interfaces}
       ${access}
       ${trustAnchor}
+      ${includeFile}
     ${cfg.extraConfig}
     ${forward}
   '';
@@ -94,6 +100,17 @@ in
         '';
       };
 
+      forwardOverTLS = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Whether to forward DNS queries over TLS";
+      };
+
+      includeFile = mkOption {
+        type = types.path;
+        default = "";
+        description = "Include configuration from file";
+      };
     };
   };
 
@@ -120,6 +137,7 @@ in
       preStart = ''
         mkdir -m 0755 -p ${stateDir}/dev/
         cp ${confFile} ${stateDir}/unbound.conf
+        cp ${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt ${stateDir}/
         ${optionalString cfg.enableRootTrustAnchor ''
           ${cfg.package}/bin/unbound-anchor -a ${rootTrustAnchorFile} || echo "Root anchor updated!"
           chown unbound ${stateDir} ${rootTrustAnchorFile}
