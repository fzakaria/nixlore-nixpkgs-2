From: "Luis De Siqueira" <luis@pleme.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] add devMode conditional
Date: Tue, 17 Jan 2023 21:19:48 +0000
Message-ID: <211287.patch.3463daca1ddc@nixpkgs.nixlore.dev>
In-Reply-To: <211287@nixpkgs.nixlore.dev>
References: <211287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211287/commits/3463daca1ddc9e6d898211d1e359639bc2c1ee63
X-GitHub-Login: drzln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/consul.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index dd77f25f3a80..d2eb6a9ec518 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -19,6 +19,12 @@ let
   devices = attrValues (filterAttrs (_: i: i != null) cfg.interface);
   systemdDevices = forEach devices
     (i: "sys-subsystem-net-devices-${utils.escapeSystemdPath i}.device");
+
+  consulCmdStr = if cfg.devMode then 
+    "@${cfg.package}/bin/consul consul agent -dev" 
+    else 
+    "@${cfg.package}/bin/consul consul agent -config-dir /etc/consul.d"
+      + concatMapStrings (n: " -config-file ${n}") configFiles;
 in
 {
   options = {
@@ -206,8 +212,7 @@ in
             (filterAttrs (n: _: hasPrefix "consul.d/" n) config.environment.etc);
 
         serviceConfig = {
-          ExecStart = "@${cfg.package}/bin/consul consul agent -config-dir /etc/consul.d"
-            + concatMapStrings (n: " -config-file ${n}") configFiles;
+          ExecStart = consulCmdStr;
           ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
           PermissionsStartOnly = true;
           User = if cfg.dropPrivileges then "consul" else null;
