From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos: add networking.services overrides for /etc/services
Date: Wed, 30 Aug 2023 09:10:36 +0000
Message-ID: <252308.patch.6db249d73a91@nixpkgs.nixlore.dev>
In-Reply-To: <252308@nixpkgs.nixlore.dev>
References: <252308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252308/commits/6db249d73a91cc0c1513fd8473a57410b0de2859
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix | 66 ++++++++++++++++++++++++++++-
 1 file changed, 65 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index aa6d75e199f9c..4e8061a5c88e4 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -11,6 +11,28 @@ let
 
   localhostMultiple = any (elem "localhost") (attrValues (removeAttrs cfg.hosts [ "127.0.0.1" "::1" ]));
 
+  localServicesFile =
+    pkgs.runCommand "etc-services" { preferLocalBuild = true; } (let
+      overrides = lib.pipe cfg.services [
+        (lib.attrsets.mapAttrsToList (name:
+          { port, protocols, aliases }:
+          (map (proto: "${name} ${toString port}/${proto} ${toString aliases}")
+            protocols)))
+        lib.lists.flatten
+        lib.strings.concatLines
+      ];
+      deletions =
+        map (name: "-e '/^${name} .*/d'") (builtins.attrNames cfg.services);
+    in ''
+      cat << EOF > $out
+      ${overrides}
+      EOF
+      sed \
+        ${toString deletions} \
+        < ${pkgs.iana-etc}/etc/services \
+        >> $out
+    '');
+
 in
 
 {
@@ -146,6 +168,45 @@ in
         '';
       };
     };
+
+    networking.services = lib.mkOption {
+      description = "Internet network services list overrides";
+      default = { };
+      example = {
+        netstat = {
+          port = 15;
+          protocols = [ "tcp" ];
+        };
+        qotd = {
+          port = 17;
+          protocols = [ "tcp" ];
+          aliases = [ "quote" ];
+        };
+        msp = {
+          port = 18;
+          protocols = [ "tcp" "udp" ];
+        };
+      };
+      type = with lib.types;
+        attrsOf (submodule {
+          options = {
+            port = lib.mkOption {
+              description = "Port number.";
+              type = port;
+            };
+            protocols = lib.mkOption {
+              description = "Type of protocol. Typical values include tcp and udp.";
+              type = listOf str;
+            };
+            aliases = lib.mkOption {
+              description = "List of other names for this service.";
+              type = listOf str;
+              default = [ ];
+            };
+          };
+        });
+    };
+
   };
 
   config = {
@@ -190,7 +251,10 @@ in
 
     environment.etc =
       { # /etc/services: TCP/UDP port assignments.
-        services.source = pkgs.iana-etc + "/etc/services";
+        services.source =
+          if cfg.services == {}
+          then "${pkgs.iana-etc}/etc/services"
+          else localServicesFile;
 
         # /etc/protocols: IP protocol numbers.
         protocols.source  = pkgs.iana-etc + "/etc/protocols";
