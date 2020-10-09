From: "GTrunSec" <gtrunsec@hardenedlinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apache-kafka: remove deprecated flags
Date: Fri, 09 Oct 2020 23:05:05 +0000
Message-ID: <100115.patch.6cc8a8e1e613@nixpkgs.nixlore.dev>
In-Reply-To: <100115@nixpkgs.nixlore.dev>
References: <100115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100115/commits/6cc8a8e1e6139113561e1376e4c407ce16b85d8d
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/apache-kafka.nix | 10 ++++------
 nixos/tests/kafka.nix                        | 12 +++++++++---
 2 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/apache-kafka.nix b/nixos/modules/services/misc/apache-kafka.nix
index 919b86e385d8..a147c341b6c1 100644
--- a/nixos/modules/services/misc/apache-kafka.nix
+++ b/nixos/modules/services/misc/apache-kafka.nix
@@ -94,14 +94,12 @@ in {
         "-server"
         "-Xmx1G"
         "-Xms1G"
-        "-XX:+UseCompressedOops"
         "-XX:+UseG1GC"
-        "-XX:+UseConcMarkSweepGC"
-        "-XX:+CMSClassUnloadingEnabled"
-        "-XX:+CMSScavengeBeforeRemark"
-        "-XX:+DisableExplicitGC"
+        "-XX:+ExplicitGCInvokesConcurrent"
+        "-XX:InitiatingHeapOccupancyPercent=35"
+        "-XX:MaxGCPauseMillis=20"
+        "-XX:InitiatingHeapOccupancyPercent=35"
         "-Djava.awt.headless=true"
-        "-Djava.net.preferIPv4Stack=true"
       ];
       type = types.listOf types.str;
       example = [
diff --git a/nixos/tests/kafka.nix b/nixos/tests/kafka.nix
index 88e30b62baa2..1fdd86e58196 100644
--- a/nixos/tests/kafka.nix
+++ b/nixos/tests/kafka.nix
@@ -32,9 +32,15 @@ let
           zookeeper = "zookeeper1:2181";
           # These are the default options, but UseCompressedOops doesn't work with 32bit JVM
           jvmOptions = [
-            "-server" "-Xmx1G" "-Xms1G" "-XX:+UseParNewGC" "-XX:+UseConcMarkSweepGC" "-XX:+CMSClassUnloadingEnabled"
-            "-XX:+CMSScavengeBeforeRemark" "-XX:+DisableExplicitGC" "-Djava.awt.headless=true" "-Djava.net.preferIPv4Stack=true"
-          ] ++ optionals (! pkgs.stdenv.isi686 ) [ "-XX:+UseCompressedOops" ];
+            "-Xmx1G"
+            "-Xms1G"
+            "-XX:+UseG1GC"
+            "-XX:+ExplicitGCInvokesConcurrent"
+            "-XX:InitiatingHeapOccupancyPercent=35"
+            "-XX:MaxGCPauseMillis=20"
+            "-XX:InitiatingHeapOccupancyPercent=35"
+            "-Djava.awt.headless=true"
+          ];
         };
 
         networking.firewall.allowedTCPPorts = [ 9092 ];
