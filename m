From: "mib" <mib@mib.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-monero-exporter: init at 0.0.2
Date: Fri, 15 Sep 2023 15:17:31 +0000
Message-ID: <255314.patch.818b6f8501aa@nixpkgs.nixlore.dev>
In-Reply-To: <255314@nixpkgs.nixlore.dev>
References: <255314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255314/commits/818b6f8501aa72aa5d30add64b5d914ea58f2b09
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/monero-exporter.nix | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/servers/monitoring/prometheus/monero-exporter.nix

diff --git a/pkgs/servers/monitoring/prometheus/monero-exporter.nix b/pkgs/servers/monitoring/prometheus/monero-exporter.nix
new file mode 100644
index 000000000000..6818a45e212f
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/monero-exporter.nix
@@ -0,0 +1,26 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+}:
+buildGoModule rec {
+  pname = "monero-exporter";
+  version = "0.0.2";
+
+  src = fetchFromGitHub {
+    owner = "cirocosta";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-MIWsWpLuUKITrce5bsJSau5ssLWkDcbWkCIIRYfveAA=";
+  };
+
+  vendorHash = "sha256-xhay4gu4LIijXlNdeHsWO7n/uHrodLNoGJBj/JH7rgs=";
+
+  meta = with lib; {
+    description = "Prometheus exporter for Monero nodes";
+    homepage = "https://github.com/cirocosta/monero-exporter";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mib ];
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    mainProgram = "monero-exporter";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec064e39fd7d..a1b68faf4135 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27347,6 +27347,7 @@ with pkgs;
   prometheus-mikrotik-exporter = callPackage ../servers/monitoring/prometheus/mikrotik-exporter.nix { };
   prometheus-minio-exporter = callPackage ../servers/monitoring/prometheus/minio-exporter { };
   prometheus-modemmanager-exporter = callPackage ../servers/monitoring/prometheus/modemmanager-exporter.nix { };
+  prometheus-monero-exporter = callPackage ../servers/monitoring/prometheus/monero-exporter.nix { };
   prometheus-mysqld-exporter = callPackage ../servers/monitoring/prometheus/mysqld-exporter.nix { };
   prometheus-nats-exporter = callPackage ../servers/monitoring/prometheus/nats-exporter.nix { };
   prometheus-nextcloud-exporter = callPackage ../servers/monitoring/prometheus/nextcloud-exporter.nix { };
