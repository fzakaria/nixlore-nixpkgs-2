From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] nixos/tests/prometheus.exporters.smartctl: init
Date: Fri, 17 Dec 2021 17:02:45 +0000
Message-ID: <151103.patch.ee2be076a2c5@nixpkgs.nixlore.dev>
In-Reply-To: <151103@nixpkgs.nixlore.dev>
References: <151103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151103/commits/ee2be076a2c52b6284ee87cc57ce9cccf8ec47a3
X-GitHub-Login: tapayne88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starts the exporter, checks it answers via HTTP, checks that it can't
detect the device type of the virtual disk.

(cherry picked from commit 02316a4565428d6c392dfa5f3ff3e87771783184)
---
 nixos/tests/prometheus-exporters.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 80052a40c3f8..62deb3864951 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -1018,6 +1018,25 @@ let
       '';
     };
 
+    smartctl = {
+      exporterConfig = {
+        enable = true;
+        devices = [
+          "/dev/vda"
+        ];
+      };
+      exporterTest = ''
+        wait_for_unit("prometheus-smartctl-exporter.service")
+        wait_for_open_port("9633")
+        wait_until_succeeds(
+          "curl -sSf 'localhost:9633/metrics'"
+        )
+        wait_until_succeeds(
+            'journalctl -eu prometheus-smartctl-exporter.service -o cat | grep "/dev/vda: Unable to detect device type"'
+        )
+      '';
+    };
+
     smokeping = {
       exporterConfig = {
         enable = true;
