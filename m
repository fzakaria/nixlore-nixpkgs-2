From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] netdata: fix daemon config
Date: Tue, 07 Mar 2023 21:04:03 +0000
Message-ID: <220047.patch.31b71c358600@nixpkgs.nixlore.dev>
In-Reply-To: <220047@nixpkgs.nixlore.dev>
References: <220047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220047/commits/31b71c358600c91344df0d9ddc6ff91d7ff49ac7
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

directory config moved, and we should output to journald
---
 nixos/modules/services/monitoring/netdata.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 7fb67433c374..5f3eee6113b7 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -28,9 +28,15 @@ let
   '';
 
   localConfig = {
-    global = {
-      "config directory" = "/etc/netdata/conf.d";
-      "plugins directory" = concatStringsSep " " plugins;
+    directories = {
+      "config" = "/etc/netdata/conf.d";
+      "plugins" = concatStringsSep " " plugins;
+    };
+    logs = {
+      # Output to journald
+      "debug" = "none";
+      "access" = "none";
+      "error" = "syslog";
     };
     web = {
       "web files owner" = "root";
