From: "Noah Hendrickson" <nhendrickson@backtrace.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Cleaned up module option descriptions a bit, set data_dir to be written to config file.
Date: Sat, 25 Jul 2020 18:06:24 +0000
Message-ID: <93836.patch.19ba970732e3@nixpkgs.nixlore.dev>
In-Reply-To: <93836@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836/commits/19ba970732e3bd8265db1ad41c2e68e65ed2ba2d
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/teleport.nix  | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
index 0b75fbab4989..974340041867 100644
--- a/nixos/modules/services/networking/teleport.nix
+++ b/nixos/modules/services/networking/teleport.nix
@@ -13,6 +13,7 @@ let
   telConfig = {
     teleport = {
       nodename = cfg.nodename;
+      data_dir = cfg.dataDir;
       auth_token = cfg.auth_token;
       auth_servers = cfg.auth_servers;
       auth_service = cfg.auth_service;
@@ -45,53 +46,53 @@ let
       type = mkOption {
         type = types.str;
         default = "local";
-        description = "Set the authentication type for the Teleport Daemon.";
+        description = "Set the authentication type for the Teleport Auth Service.";
       };
       second_factor = mkOption {
         type = types.str;
         default = "otp";
-        description = "Set the authentication second factor type for the Teleport Daemon.";
+        description = "Set the authentication second factor type for the Teleport Auth Service.";
       };
     };
     listen_addr = mkOption {
       type = types.str;
       default = "0.0.0.0:3025";
-      description = "Set the address to listen on for the Teleport Daemon Auth Service.";
+      description = "Set the address to listen on for the Teleport Auth Service.";
     };
     public_addr = mkOption {
       type = types.str;
       default = "";
-      description = "Set the public address/dns entry to listen on for the Teleport Daemon Auth Service.";
+      description = "Set the public address/dns entry to listen on for the Teleport Auth Service.";
     };
     tokens = mkOption {
       type = types.listOf types.str;
       default = [ "" ];
-      description = "Set the tokens to authenticate nodes with for the Teleport Daemon.";
+      description = "Set the tokens to authenticate nodes with for the Teleport cluster.";
     };
     session_recording = mkOption {
       type = types.str;
       default = "node";
-      description = "Configure whether to enable session recording and for what node type for the Teleport Daemon.";
+      description = "Configure whether to enable session recording and for what node type for the Teleport cluster.";
     };
     client_idle_timeout = mkOption {
       type = types.str;
       default = "1hr";
-      description = "Set the client idle timeout before certs need to be reauthenticated for the Teleport Daemon.";
+      description = "Set the client idle timeout before certs need to be reauthenticated for the Teleport cluster.";
     };
     disconnect_expired_cert = mkOption {
       type = types.str;
       default = "yes";
-      description = "Set whether to disconnect a client when their cert expires for the Teleport Daemon.";
+      description = "Set whether to disconnect a client when their cert expires for the Teleport cluster.";
     };
     keep_alive_interval = mkOption {
       type = types.int;
       default = 15;
-      description = "Set the keep alive internal for the Teleport Daemon.";
+      description = "Set the keep alive internal for the Teleport cluster.";
     };
     keep_alive_count_max = mkOption {
       type = types.int;
       default = 3;
-      description = "Set the keep alive interval max count for the Teleport Daemon.";
+      description = "Set the keep alive interval max count for the Teleport cluster.";
     };
   };
   telTypes.ssh_service = {
