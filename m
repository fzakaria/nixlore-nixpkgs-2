From: "Noah Hendrickson" <nhendrickson@backtrace.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Added descriptions to all service config options.
Date: Sat, 25 Jul 2020 18:06:23 +0000
Message-ID: <93836.patch.f870b9ef29ac@nixpkgs.nixlore.dev>
In-Reply-To: <93836@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836/commits/f870b9ef29ac1eda453d5228c8eb30bd5b0c72aa
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/teleport.nix  | 42 +++++++++++++++++--
 1 file changed, 38 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
index f493ca44eb9a..0b75fbab4989 100644
--- a/nixos/modules/services/networking/teleport.nix
+++ b/nixos/modules/services/networking/teleport.nix
@@ -34,79 +34,97 @@ let
     enabled = mkOption {
       type = types.str;
       default = "off";
+      description = "Whether to enable the Teleport Daemon Auth Service";
     };
     cluster_name = mkOption {
       type = types.str;
       default = "";
+      description = "Set the name of the cluster for the Teleport Daemon.";
     };
     authentication = {
       type = mkOption {
         type = types.str;
         default = "local";
+        description = "Set the authentication type for the Teleport Daemon.";
       };
       second_factor = mkOption {
         type = types.str;
         default = "otp";
+        description = "Set the authentication second factor type for the Teleport Daemon.";
       };
     };
     listen_addr = mkOption {
       type = types.str;
-      default = "";
+      default = "0.0.0.0:3025";
+      description = "Set the address to listen on for the Teleport Daemon Auth Service.";
     };
     public_addr = mkOption {
       type = types.str;
       default = "";
+      description = "Set the public address/dns entry to listen on for the Teleport Daemon Auth Service.";
     };
     tokens = mkOption {
       type = types.listOf types.str;
       default = [ "" ];
+      description = "Set the tokens to authenticate nodes with for the Teleport Daemon.";
     };
     session_recording = mkOption {
       type = types.str;
       default = "node";
+      description = "Configure whether to enable session recording and for what node type for the Teleport Daemon.";
     };
     client_idle_timeout = mkOption {
       type = types.str;
       default = "1hr";
+      description = "Set the client idle timeout before certs need to be reauthenticated for the Teleport Daemon.";
     };
     disconnect_expired_cert = mkOption {
       type = types.str;
       default = "yes";
+      description = "Set whether to disconnect a client when their cert expires for the Teleport Daemon.";
     };
     keep_alive_interval = mkOption {
       type = types.int;
       default = 15;
+      description = "Set the keep alive internal for the Teleport Daemon.";
     };
     keep_alive_count_max = mkOption {
       type = types.int;
       default = 3;
+      description = "Set the keep alive interval max count for the Teleport Daemon.";
     };
   };
   telTypes.ssh_service = {
     enabled = mkOption {
       type = types.str;
       default = "on";
+      description = "Whether to enable the Teleport Daemon SSH Service";
     };
     listen_addr = mkOption {
       type = types.str;
       default = "0.0.0.0:3022";
+      description = "Set the address to listen on for the Teleport Daemon SSH Service.";
     };
     public_addr = mkOption {
       type = types.str;
       default = "";
+      description = "Set the public address/dns entry to listen on for the Teleport Daemon SSH Service.";
     };
     permit_user_env = mkOption {
       type = types.bool;
       default = false;
+      description = "Enable reading ~/.tsh/environment before creating a session.";
     };
     pam = {
       enabled = mkOption {
         type = types.bool;
         default = false;
+        description = "Whether to enable the pam integration for the Teleport Daemon.";
       };
       service_name = mkOption {
         type = types.str;
         default = "sshd";
+        description = "What service type to ape with the pam integration for the Teleport Daemon.";
       };
     };
   };
@@ -114,26 +132,37 @@ let
     enabled = mkOption {
       type = types.str;
       default = "off";
+      description = "Whether to enable the Teleport Daemon SSH Proxy Service";
     };
     listen_addr = mkOption {
+      type = types.str;
+      default = "0.0.0.0:3023";
+      description = "Set the address to listen on for the Teleport Daemon SSH Proxy Service";
+    };
+    public_addr = mkOption {
       type = types.str;
       default = "";
+      description = "Set the public address/dns entry to listen on for the Teleport Daemon SSH Proxy Web Service";
     };
     web_listen_addr = mkOption {
       type = types.str;
-      default = "";
+      default = "0.0.0.0:3008";
+      description = "Set the public address to listen on for the Teleport Daemon SSH Proxy Web Service";
     };
     tunnel_listen_addr = mkOption {
       type = types.str;
-      default = "";
+      default = "0.0.0.0:3024";
+      description = "Set the address to listen on for reverse tunneling for the Teleport Daemon SSH Proxy Web Service";
     };
     https_key_file = mkOption {
       type = types.str;
       default = "";
+      description = "Set the path to the ssl key file to enable https support for the Teleport Daemon SSH Proxy Web Service";
     };
     https_cert_file = mkOption {
       type = types.str;
       default = "";
+      description = "Set the path to the ssl certificate to enable https support for the Teleport Daemon SSH Proxy Web Service";
     };
   };
   
@@ -154,28 +183,33 @@ in {
       nodename = mkOption {
         type = types.str;
         default = "";
+        description = "Set the name of the node for the Teleport SSH Daemon";
       };
       auth_token = mkOption {
         type = types.str;
         default = "";
+        description = "The token to auth with to your teleport cluster.";
       };
       auth_servers = mkOption {
         type = types.listOf types.str;
         default = [ "" ];
-        description = "";
+        description = "Auth servers to use in your teleport cluster.";
       };
       advertise_ip = mkOption {
         type = types.str;
         default = "";
+        description = "IP of your node to advertise to your cluster, for NAT'd setups";
       };
       connection_limits = {
         max_connection = mkOption {
           type = types.int;
           default = 1000;
+          description = "Max amount of connections allowed to your teleport node at once.";
         };
         max_users = mkOption {
           type = types.int;
           default = 250;
+          description = "Max amount of users allowed to connect to your teleport node at once.";
         };
       };
       inherit (telTypes) ssh_service auth_service proxy_service;
