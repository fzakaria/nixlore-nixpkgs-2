From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epmd: provide default
Date: Mon, 30 Aug 2021 11:52:50 +0000
Message-ID: <136170.patch.9019408f3ac3@nixpkgs.nixlore.dev>
In-Reply-To: <136170@nixpkgs.nixlore.dev>
References: <136170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136170/commits/9019408f3ac35bf1a8f5984f51cb4e6f9ef9fd7a
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/epmd.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/epmd.nix b/nixos/modules/services/networking/epmd.nix
index 6fc8ed2aa0ef..3899d164f16a 100644
--- a/nixos/modules/services/networking/epmd.nix
+++ b/nixos/modules/services/networking/epmd.nix
@@ -28,7 +28,7 @@ in
     listenStream = mkOption
       {
         type = types.str;
-        default = null;
+        default = "[::]:4369";
         description = ''
           the listenStream used by the systemd socket.
           see https://www.freedesktop.org/software/systemd/man/systemd.socket.html#ListenStream= for more informations.
@@ -41,7 +41,7 @@ in
   ###### implementation
   config = mkIf cfg.enable {
     assertions = [{
-      assertion = cfg.listenStream == null -> config.networking.enableIPv6;
+      assertion = cfg.listenStream == "[::]:4369" -> config.networking.enableIPv6;
       message = "epmd listens by default on ipv6, enable ipv6 or change config.services.epmd.listenStream";
     }];
     systemd.sockets.epmd = rec {
@@ -49,7 +49,7 @@ in
       wantedBy = [ "sockets.target" ];
       before = wantedBy;
       socketConfig = {
-        ListenStream = if cfg.listenStream != null then cfg.listenStream else "[::]:4369";
+        ListenStream = cfg.listenStream;
         Accept = "false";
       };
     };
