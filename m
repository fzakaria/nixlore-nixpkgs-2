From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/powerdns: replace extraConfig with settings option
Date: Sat, 22 Jan 2022 00:34:34 +0000
Message-ID: <156111.patch.f47e589de53c@nixpkgs.nixlore.dev>
In-Reply-To: <156111@nixpkgs.nixlore.dev>
References: <156111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156111/commits/f47e589de53cec444a20c8722f25828eb8163b29
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/powerdns.nix  | 23 +++++++++++++++----
 nixos/tests/powerdns.nix                      |  8 +++----
 2 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/powerdns.nix b/nixos/modules/services/networking/powerdns.nix
index 8cae61b83543..6e031ee370de 100644
--- a/nixos/modules/services/networking/powerdns.nix
+++ b/nixos/modules/services/networking/powerdns.nix
@@ -4,15 +4,24 @@ with lib;
 
 let
   cfg = config.services.powerdns;
-  configDir = pkgs.writeTextDir "pdns.conf" "${cfg.extraConfig}";
-in {
+  configDir = pkgs.writeTextDir "pdns.conf" (concatStringsSep "\n" (mapAttrsToList (key: value: "${key}=${toStr value}") cfg.settings));
+  toStr = value:
+    if value == true then "yes"
+    else if value == false then "no"
+    else builtins.toString value
+  ;
+in
+{
+  imports = [
+    (mkRemovedOptionModule [ "services" "powerdns" "extraConfig" ] "Use services.powerdns.settings instead.")
+  ];
+
   options = {
     services.powerdns = {
       enable = mkEnableOption "PowerDNS domain name server";
 
-      extraConfig = mkOption {
-        type = types.lines;
-        default = "launch=bind";
+      settings = mkOption {
+        type = with types; attrsOf (oneOf [ bool int str ]);
         description = ''
           PowerDNS configuration. Refer to
           <link xlink:href="https://doc.powerdns.com/authoritative/settings.html"/>
@@ -24,6 +33,10 @@ in {
 
   config = mkIf cfg.enable {
 
+    services.powerdns.settings = {
+      launch = mkDefault "bind";
+    };
+
     systemd.packages = [ pkgs.powerdns ];
 
     systemd.services.pdns = {
diff --git a/nixos/tests/powerdns.nix b/nixos/tests/powerdns.nix
index d025934ad2b3..458d97890c1f 100644
--- a/nixos/tests/powerdns.nix
+++ b/nixos/tests/powerdns.nix
@@ -7,10 +7,10 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
 
   nodes.server = { ... }: {
     services.powerdns.enable = true;
-    services.powerdns.extraConfig = ''
-      launch=gmysql
-      gmysql-user=pdns
-    '';
+    services.powerdns.settings = {
+      launch = "gmysql";
+      gmysql-user = "pdns";
+    };
 
     services.mysql = {
       enable = true;
