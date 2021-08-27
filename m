From: "Alexander Rezvov" <rezvov@majordomo.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-junos-exporter: init at v0.9.10
Date: Fri, 27 Aug 2021 10:37:49 +0000
Message-ID: <135893.patch.4fe8088d2613@nixpkgs.nixlore.dev>
In-Reply-To: <135893@nixpkgs.nixlore.dev>
References: <135893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135893/commits/4fe8088d26139cf40d3869b10bce1b1a254c13e8
X-GitHub-Login: arezvov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/junos-exporter.nix  | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/servers/monitoring/prometheus/junos-exporter.nix

diff --git a/pkgs/servers/monitoring/prometheus/junos-exporter.nix b/pkgs/servers/monitoring/prometheus/junos-exporter.nix
new file mode 100644
index 000000000000..03d95de3d499
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/junos-exporter.nix
@@ -0,0 +1,25 @@
+{ lib, buildGoModule, fetchFromGitHub, net-snmp, nixosTests }:
+
+buildGoModule rec {
+  pname = "junos_exporter";
+  version = "0.9.10";
+
+  src = fetchFromGitHub {
+    owner = "czerwonk";
+    repo = "junos_exporter";
+    rev = version;
+    sha256 = "0yi8yxwgcc129yi29w6mq03yri2n3aa5fcg578ly2krnqs55x624";
+  };
+
+  vendorSha256 = "082cj25jfrkjihs76i1zdbfyb2096ihkdasw04w5008ab51j9016";
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Exporter for metrics from devices running JunOS (via SSH)";
+    homepage = "https://github.com/czerwonk/junos_exporter";
+    license = licenses.mit;
+    maintainers = with maintainers; [ arezvov ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0083ae3ac496..852ffd0ef611 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20393,6 +20393,7 @@ with pkgs;
   prometheus-jitsi-exporter = callPackage ../servers/monitoring/prometheus/jitsi-exporter.nix { };
   prometheus-jmx-httpserver = callPackage ../servers/monitoring/prometheus/jmx-httpserver.nix {  };
   prometheus-json-exporter = callPackage ../servers/monitoring/prometheus/json-exporter.nix { };
+  prometheus-junos-exporter = callPackage ../servers/monitoring/prometheus/junos-exporter.nix { };
   prometheus-kea-exporter = callPackage ../servers/monitoring/prometheus/kea-exporter.nix { };
   prometheus-keylight-exporter = callPackage ../servers/monitoring/prometheus/keylight-exporter.nix { };
   prometheus-knot-exporter = callPackage ../servers/monitoring/prometheus/knot-exporter.nix { };
