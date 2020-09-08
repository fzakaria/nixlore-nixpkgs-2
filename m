From: "Henri Menke" <henrimenke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/shadowsocks: add test without plugin
Date: Tue, 08 Sep 2020 22:17:21 +0000
Message-ID: <97478.patch.085b1b9f9162@nixpkgs.nixlore.dev>
In-Reply-To: <97478@nixpkgs.nixlore.dev>
References: <97478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97478/commits/085b1b9f9162f20262810bdbe3af46a1551a3d1e
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/shadowsocks.nix       |  2 +-
 nixos/tests/all-tests.nix                     |  2 +-
 nixos/tests/shadowsocks.nix                   | 80 ------------------
 nixos/tests/shadowsocks/common.nix            | 84 +++++++++++++++++++
 nixos/tests/shadowsocks/default.nix           | 16 ++++
 5 files changed, 102 insertions(+), 82 deletions(-)
 delete mode 100644 nixos/tests/shadowsocks.nix
 create mode 100644 nixos/tests/shadowsocks/common.nix
 create mode 100644 nixos/tests/shadowsocks/default.nix

diff --git a/nixos/modules/services/networking/shadowsocks.nix b/nixos/modules/services/networking/shadowsocks.nix
index 6009a91cbb20..d2541f9a6dff 100644
--- a/nixos/modules/services/networking/shadowsocks.nix
+++ b/nixos/modules/services/networking/shadowsocks.nix
@@ -147,7 +147,7 @@ in
       description = "shadowsocks-libev Daemon";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      path = [ pkgs.shadowsocks-libev cfg.plugin ] ++ optional (cfg.passwordFile != null) pkgs.jq;
+      path = [ pkgs.shadowsocks-libev ] ++ optional (cfg.plugin != null) cfg.plugin ++ optional (cfg.passwordFile != null) pkgs.jq;
       serviceConfig.PrivateTmp = true;
       script = ''
         ${optionalString (cfg.passwordFile != null) ''
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e50c2c7c801f..8048c885e15c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -309,7 +309,7 @@ in
   sanoid = handleTest ./sanoid.nix {};
   sddm = handleTest ./sddm.nix {};
   service-runner = handleTest ./service-runner.nix {};
-  shadowsocks = handleTest ./shadowsocks.nix {};
+  shadowsocks = handleTest ./shadowsocks {};
   shattered-pixel-dungeon = handleTest ./shattered-pixel-dungeon.nix {};
   shiori = handleTest ./shiori.nix {};
   signal-desktop = handleTest ./signal-desktop.nix {};
diff --git a/nixos/tests/shadowsocks.nix b/nixos/tests/shadowsocks.nix
deleted file mode 100644
index 6cb288f76118..000000000000
--- a/nixos/tests/shadowsocks.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-import ./make-test-python.nix ({ pkgs, lib, ... }: {
-    name = "shadowsocks";
-    meta = {
-      maintainers = with lib.maintainers; [ hmenke ];
-    };
-
-    nodes = {
-      server = {
-        boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
-        networking.useDHCP = false;
-        networking.interfaces.eth1.ipv4.addresses = [
-          { address = "192.168.0.1"; prefixLength = 24; }
-        ];
-        networking.firewall.rejectPackets = true;
-        networking.firewall.allowedTCPPorts = [ 8488 ];
-        networking.firewall.allowedUDPPorts = [ 8488 ];
-        services.shadowsocks = {
-          enable = true;
-          encryptionMethod = "chacha20-ietf-poly1305";
-          password = "pa$$w0rd";
-          localAddress = [ "0.0.0.0" ];
-          port = 8488;
-          fastOpen = false;
-          mode = "tcp_and_udp";
-          plugin = "${pkgs.shadowsocks-v2ray-plugin}/bin/v2ray-plugin";
-          pluginOpts = "server;host=nixos.org";
-        };
-        services.nginx = {
-          enable = true;
-          virtualHosts.server = {
-            locations."/".root = pkgs.writeTextDir "index.html" "It works!";
-          };
-        };
-      };
-
-      client = {
-        networking.useDHCP = false;
-        networking.interfaces.eth1.ipv4.addresses = [
-          { address = "192.168.0.2"; prefixLength = 24; }
-        ];
-        systemd.services.shadowsocks-client = {
-          description = "connect to shadowsocks";
-          after = [ "network.target" ];
-          wantedBy = [ "multi-user.target" ];
-          path = with pkgs; [
-            shadowsocks-libev
-            shadowsocks-v2ray-plugin
-          ];
-          script = ''
-            exec ss-local \
-                -s 192.168.0.1 \
-                -p 8488 \
-                -l 1080 \
-                -k 'pa$$w0rd' \
-                -m chacha20-ietf-poly1305 \
-                -a nobody \
-                --plugin "${pkgs.shadowsocks-v2ray-plugin}/bin/v2ray-plugin" \
-                --plugin-opts "host=nixos.org"
-          '';
-        };
-      };
-    };
-
-    testScript = ''
-      start_all()
-
-      server.wait_for_unit("shadowsocks-libev.service")
-      client.wait_for_unit("shadowsocks-client.service")
-
-      client.fail(
-          "${pkgs.curl}/bin/curl 192.168.0.1:80"
-      )
-
-      msg = client.succeed(
-          "${pkgs.curl}/bin/curl --socks5 localhost:1080 192.168.0.1:80"
-      )
-      assert msg == "It works!", "Could not connect through shadowsocks"
-    '';
-  }
-)
diff --git a/nixos/tests/shadowsocks/common.nix b/nixos/tests/shadowsocks/common.nix
new file mode 100644
index 000000000000..8cbbc3f20684
--- /dev/null
+++ b/nixos/tests/shadowsocks/common.nix
@@ -0,0 +1,84 @@
+{ name
+, plugin ? null
+, pluginOpts ? ""
+}:
+
+import ../make-test-python.nix ({ pkgs, lib, ... }: {
+    inherit name;
+    meta = {
+      maintainers = with lib.maintainers; [ hmenke ];
+    };
+
+    nodes = {
+      server = {
+        boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
+        networking.useDHCP = false;
+        networking.interfaces.eth1.ipv4.addresses = [
+          { address = "192.168.0.1"; prefixLength = 24; }
+        ];
+        networking.firewall.rejectPackets = true;
+        networking.firewall.allowedTCPPorts = [ 8488 ];
+        networking.firewall.allowedUDPPorts = [ 8488 ];
+        services.shadowsocks = {
+          enable = true;
+          encryptionMethod = "chacha20-ietf-poly1305";
+          password = "pa$$w0rd";
+          localAddress = [ "0.0.0.0" ];
+          port = 8488;
+          fastOpen = false;
+          mode = "tcp_and_udp";
+        } // lib.optionalAttrs (plugin != null) {
+          inherit plugin;
+          pluginOpts = "server;${pluginOpts}";
+        };
+        services.nginx = {
+          enable = true;
+          virtualHosts.server = {
+            locations."/".root = pkgs.writeTextDir "index.html" "It works!";
+          };
+        };
+      };
+
+      client = {
+        networking.useDHCP = false;
+        networking.interfaces.eth1.ipv4.addresses = [
+          { address = "192.168.0.2"; prefixLength = 24; }
+        ];
+        systemd.services.shadowsocks-client = {
+          description = "connect to shadowsocks";
+          after = [ "network.target" ];
+          wantedBy = [ "multi-user.target" ];
+          path = with pkgs; [ shadowsocks-libev ];
+          script = ''
+            exec ss-local \
+                -s 192.168.0.1 \
+                -p 8488 \
+                -l 1080 \
+                -k 'pa$$w0rd' \
+                -m chacha20-ietf-poly1305 \
+                -a nobody \
+                ${lib.optionalString (plugin != null) ''
+                  --plugin "${plugin}" --plugin-opts "${pluginOpts}"
+                ''}
+          '';
+        };
+      };
+    };
+
+    testScript = ''
+      start_all()
+
+      server.wait_for_unit("shadowsocks-libev.service")
+      client.wait_for_unit("shadowsocks-client.service")
+
+      client.fail(
+          "${pkgs.curl}/bin/curl 192.168.0.1:80"
+      )
+
+      msg = client.succeed(
+          "${pkgs.curl}/bin/curl --socks5 localhost:1080 192.168.0.1:80"
+      )
+      assert msg == "It works!", "Could not connect through shadowsocks"
+    '';
+  }
+)
diff --git a/nixos/tests/shadowsocks/default.nix b/nixos/tests/shadowsocks/default.nix
new file mode 100644
index 000000000000..37a8c3c9d0d3
--- /dev/null
+++ b/nixos/tests/shadowsocks/default.nix
@@ -0,0 +1,16 @@
+{ system ? builtins.currentSystem
+, config ? { }
+, pkgs ? import ../../.. { inherit system config; }
+}:
+
+{
+  "basic" = import ./common.nix {
+    name = "basic";
+  };
+
+  "v2ray-plugin" = import ./common.nix {
+    name = "v2ray-plugin";
+    plugin = "${pkgs.shadowsocks-v2ray-plugin}/bin/v2ray-plugin";
+    pluginOpts = "host=nixos.org";
+  };
+}
