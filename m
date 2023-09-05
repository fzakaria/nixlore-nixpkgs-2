From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/xandikos: support UNIX sockets, use systemd socket activation
Date: Tue, 05 Sep 2023 21:45:59 +0000
Message-ID: <253523.patch.aa9600655c11@nixpkgs.nixlore.dev>
In-Reply-To: <253523@nixpkgs.nixlore.dev>
References: <253523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253523/commits/aa9600655c11f8d5b9c628f6f7876c6f11e8b1d4
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way systemd takes care of the owner and the permissions of the socket.
---
 .../modules/services/networking/xandikos.nix  | 37 ++++++++++++++-----
 nixos/tests/xandikos.nix                      | 10 +----
 pkgs/servers/xandikos/default.nix             | 11 ++++++
 3 files changed, 41 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/networking/xandikos.nix b/nixos/modules/services/networking/xandikos.nix
index 6d1ddc74c719a..62cb77e721d1b 100644
--- a/nixos/modules/services/networking/xandikos.nix
+++ b/nixos/modules/services/networking/xandikos.nix
@@ -4,6 +4,24 @@ with lib;
 
 let
   cfg = config.services.xandikos;
+
+  listenStream =
+    if cfg.address == null then
+      [ "[::1]:${toString cfg.port}" "127.0.0.1:${toString cfg.port}" ]
+    else if hasInfix "/" cfg.address then
+      [ cfg.address ]
+    else if hasInfix ":" cfg.address then
+      [ "[${cfg.address}]:${toString cfg.port}" ]
+    else
+      [ "${cfg.address}:${toString cfg.port}" ]
+    ;
+
+  nginxProxyAddress =
+    if hasInfix "/" (head listenStream) then
+      "unix:${head listenStream}"
+    else
+      head listenStream
+    ;
 in
 {
 
@@ -19,12 +37,13 @@ in
       };
 
       address = mkOption {
-        type = types.str;
-        default = "localhost";
+        type = types.nullOr types.str;
+        default = null;
         description = lib.mdDoc ''
-          The IP address on which Xandikos will listen.
+          The IP address or socket path on which Xandikos will listen.
           By default listens on localhost.
         '';
+        example = "/run/xandikos/socket";
       };
 
       port = mkOption {
@@ -92,11 +111,13 @@ in
       {
         meta.maintainers = with lib.maintainers; [ _0x4A6F ];
 
+        systemd.sockets.xandikos = {
+          wantedBy = [ "sockets.target" ];
+          socketConfig.ListenStream = listenStream;
+        };
+
         systemd.services.xandikos = {
           description = "A Simple Calendar and Contact Server";
-          after = [ "network.target" ];
-          wantedBy = [ "multi-user.target" ];
-
           serviceConfig = {
             User = "xandikos";
             Group = "xandikos";
@@ -122,8 +143,6 @@ in
             ExecStart = ''
               ${cfg.package}/bin/xandikos \
                 --directory /var/lib/xandikos \
-                --listen-address ${cfg.address} \
-                --port ${toString cfg.port} \
                 --route-prefix ${cfg.routePrefix} \
                 ${lib.concatStringsSep " " cfg.extraOptions}
             '';
@@ -137,7 +156,7 @@ in
             enable = true;
             virtualHosts."${cfg.nginx.hostName}" = {
               locations."/" = {
-                proxyPass = "http://${cfg.address}:${toString cfg.port}/";
+                proxyPass = "http://${nginxProxyAddress}";
               };
             };
           };
diff --git a/nixos/tests/xandikos.nix b/nixos/tests/xandikos.nix
index 69d78ee21e767..8289e9755aaca 100644
--- a/nixos/tests/xandikos.nix
+++ b/nixos/tests/xandikos.nix
@@ -15,8 +15,6 @@ import ./make-test-python.nix (
         xandikos_proxy = {
           networking.firewall.allowedTCPPorts = [ 80 8080 ];
           services.xandikos.enable = true;
-          services.xandikos.address = "localhost";
-          services.xandikos.port = 8080;
           services.xandikos.routePrefix = "/xandikos-prefix/";
           services.xandikos.extraOptions = [
             "--defaults"
@@ -39,9 +37,7 @@ import ./make-test-python.nix (
         start_all()
 
         with subtest("Xandikos default"):
-            xandikos_default.wait_for_unit("multi-user.target")
-            xandikos_default.wait_for_unit("xandikos.service")
-            xandikos_default.wait_for_open_port(8080)
+            xandikos_default.wait_for_unit("sockets.target")
             xandikos_default.succeed("curl --fail http://localhost:8080/")
             xandikos_default.succeed(
                 "curl -s --fail --location http://localhost:8080/ | grep -i Xandikos"
@@ -50,9 +46,7 @@ import ./make-test-python.nix (
             xandikos_client.fail("curl --fail http://xandikos_default:8080/")
 
         with subtest("Xandikos proxy"):
-            xandikos_proxy.wait_for_unit("multi-user.target")
-            xandikos_proxy.wait_for_unit("xandikos.service")
-            xandikos_proxy.wait_for_open_port(8080)
+            xandikos_proxy.wait_for_unit("sockets.target")
             xandikos_proxy.succeed("curl --fail http://localhost:8080/")
             xandikos_proxy.succeed(
                 "curl -s --fail --location http://localhost:8080/ | grep -i Xandikos"
diff --git a/pkgs/servers/xandikos/default.nix b/pkgs/servers/xandikos/default.nix
index 8421211034054..1e44f3aed517a 100644
--- a/pkgs/servers/xandikos/default.nix
+++ b/pkgs/servers/xandikos/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonApplication
 , fetchFromGitHub
+, fetchpatch
 , nixosTests
 , pythonOlder
 # dependencies
@@ -11,6 +12,7 @@
 , icalendar
 , jinja2
 , multidict
+, systemd
 , vobject
 # build dependencies
 , setuptools
@@ -32,6 +34,14 @@ buildPythonApplication rec {
     sha256 = "sha256-SqU/K3b8OML3PvFmP7L5R3Ub9vbW66xRpf79mgFZPfc=";
   };
 
+  patches = [
+    # do not listen on default address
+    (fetchpatch {
+      url = "https://github.com/jelmer/xandikos/pull/262.diff";
+      sha256 = "sha256-FiwaY0zWPjofuzmhX39rR5RELqiUYWtxySFlmKjWnDY=";
+    })
+  ];
+
   nativeBuildInputs = [
     setuptools
     wheel
@@ -45,6 +55,7 @@ buildPythonApplication rec {
     icalendar
     jinja2
     multidict
+    systemd
     vobject
   ];
 
