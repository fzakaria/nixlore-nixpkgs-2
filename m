From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/stunnel: Allow duplicate parameters via list
Date: Wed, 31 May 2023 16:10:00 +0000
Message-ID: <235224.patch.5c41013cb74e@nixpkgs.nixlore.dev>
In-Reply-To: <235224@nixpkgs.nixlore.dev>
References: <235224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235224/commits/5c41013cb74e3e3ecb9e0c351b1314f73dc49082
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix #221884

This is required to provide multiple options as is required for certain behaviour.
Such behaviour includes socket options and multiple `checkHost` instructions with mTLS.

Signed-off-by: benaryorg <binary@benary.org>
---
 nixos/modules/services/networking/stunnel.nix | 53 ++++++++++---------
 nixos/tests/stunnel.nix                       |  9 ++++
 2 files changed, 38 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
index 996e9b225392..88b37647cdba 100644
--- a/nixos/modules/services/networking/stunnel.nix
+++ b/nixos/modules/services/networking/stunnel.nix
@@ -18,16 +18,21 @@ let
       "is not possible without either verifyChain or verifyPeer enabled";
   };
 
-  removeNulls = mapAttrs (_: filterAttrs (_: v: v != null));
-  mkValueString = v:
+  removeNulls = filterAttrs (_: v: v != null);
+  mkValueString = default: v:
     if v == true then "yes"
     else if v == false then "no"
-    else generators.mkValueStringDefault {} v;
-  generateConfig = c:
-    generators.toINI {
-      mkSectionName = id;
-      mkKeyValue = k: v: "${k} = ${mkValueString v}";
-    } (removeNulls c);
+    else default v;
+  generateConfig = { sections, globalSection }:
+    generators.toINIWithGlobalSection
+      {
+        mkKeyValue = generators.mkKeyValueDefault { mkValueString = mkValueString (generators.mkValueStringDefault { }); } " = ";
+        listsAsDuplicateKeys = true;
+      }
+      {
+        sections = mapAttrs (_: removeNulls) sections;
+        globalSection = removeNulls globalSection;
+      };
 
 in
 
@@ -81,8 +86,10 @@ in
           Define the server configurations.
 
           See "SERVICE-LEVEL OPTIONS" in {manpage}`stunnel(8)`.
+
+          Lists will expand to multiple options, to be used with options which can be specified multiple times (such as `checkHost` or `socket`).
         '';
-        type = with types; attrsOf (attrsOf (nullOr (oneOf [bool int str])));
+        type = with types; let atoms = [ bool int str ]; in attrsOf (attrsOf (nullOr (oneOf (atoms ++ [ (listOf (oneOf atoms)) ]))));
         example = {
           fancyWebserver = {
             accept = 443;
@@ -100,8 +107,10 @@ in
           By default, verifyChain and OCSPaia are enabled and a CAFile is provided from pkgs.cacert.
 
           See "SERVICE-LEVEL OPTIONS" in {manpage}`stunnel(8)`.
+
+          Lists will expand to multiple options, to be used with options which can be specified multiple times (such as `checkHost` or `socket`).
         '';
-        type = with types; attrsOf (attrsOf (nullOr (oneOf [bool int str])));
+        type = with types; let atoms = [ bool int str ]; in attrsOf (attrsOf (nullOr (oneOf (atoms ++ [ (listOf (oneOf atoms)) ]))));
 
         apply = let
           applyDefaults = c:
@@ -153,21 +162,17 @@ in
 
     environment.systemPackages = [ pkgs.stunnel ];
 
-    environment.etc."stunnel.cfg".text = ''
-      ${ optionalString (cfg.user != null) "setuid = ${cfg.user}" }
-      ${ optionalString (cfg.group != null) "setgid = ${cfg.group}" }
-
-      debug = ${cfg.logLevel}
-
-      ${ optionalString cfg.fipsMode "fips = yes" }
-      ${ optionalString cfg.enableInsecureSSLv3 "options = -NO_SSLv3" }
-
-      ; ----- SERVER CONFIGURATIONS -----
-      ${ generateConfig cfg.servers }
+    environment.etc."stunnel.cfg".text = generateConfig {
+      globalSection = {
+        setuid = cfg.user;
+        setgid = cfg.group;
+        debug = cfg.logLevel;
+        fips = if cfg.fipsMode then true else null;
+        options = if cfg.enableInsecureSSLv3 then "-NO_SSLv3" else null;
+      };
+      sections = lib.mergeAttrs cfg.servers cfg.clients;
+    };
 
-      ; ----- CLIENT CONFIGURATIONS -----
-      ${ generateConfig cfg.clients }
-    '';
 
     systemd.services.stunnel = {
       description = "stunnel TLS tunneling service";
diff --git a/nixos/tests/stunnel.nix b/nixos/tests/stunnel.nix
index 22c087290fc7..63fea8281821 100644
--- a/nixos/tests/stunnel.nix
+++ b/nixos/tests/stunnel.nix
@@ -94,6 +94,12 @@ in {
             CAFile = "/authorized-server-cert.crt";
             verifyHostname = "wronghostname";
           };
+          httpsClientWithMultipleSocketOptions = {
+            accept = "83";
+            connect = "server:443";
+            CAFile = "/authorized-server-cert.crt";
+            socket = [ "l:TCP_NODELAY=1" "r:TCP_NODELAY=1" ];
+          };
         };
       };
       server = {
@@ -121,6 +127,9 @@ in {
 
       client.fail("curl --fail http://localhost:82/ > out")
       client.succeed('[[ "$(< out)" == "" ]]')
+
+      client.succeed("curl --fail http://localhost:83/ > out")
+      client.succeed('[[ "$(< out)" == "hello there" ]]')
     '';
   };
 
