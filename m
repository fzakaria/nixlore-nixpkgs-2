From: "NeverBehave" <gayhub@never.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/haproxy: check conf on build
Date: Wed, 13 Jan 2021 05:53:56 +0000
Message-ID: <109250.patch.922b35c6c1af@nixpkgs.nixlore.dev>
In-Reply-To: <109250@nixpkgs.nixlore.dev>
References: <109250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109250/commits/922b35c6c1af21567ec493b387c202c872d42ed5
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/haproxy.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/haproxy.nix b/nixos/modules/services/networking/haproxy.nix
index e9d72b35499d..9a3c19d694e6 100644
--- a/nixos/modules/services/networking/haproxy.nix
+++ b/nixos/modules/services/networking/haproxy.nix
@@ -3,12 +3,15 @@
 let
   cfg = config.services.haproxy;
 
-  haproxyCfg = pkgs.writeText "haproxy.conf" ''
+  haproxyCfg = pkgs.runCommand "haproxy.conf" { CONFIG=cfg.config; } ''
+    cat > $out <<EOF
     global
       # needed for hot-reload to work without dropping packets in multi-worker mode
       stats socket /run/haproxy/haproxy.sock mode 600 expose-fd listeners level user
-
-    ${cfg.config}
+      
+    EOF
+    echo "$CONFIG" >> $out
+    ${pkgs.haproxy}/sbin/haproxy -c -f $out
   '';
 
 in
