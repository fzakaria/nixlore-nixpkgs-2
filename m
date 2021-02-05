From: "Rovanion Luckey" <rovanion.luckey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] prometheus: Add package prometheus-slurm-exporter
Date: Fri, 05 Feb 2021 11:02:43 +0000
Message-ID: <112010.patch.d6e20751abba@nixpkgs.nixlore.dev>
In-Reply-To: <112010@nixpkgs.nixlore.dev>
References: <112010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112010/commits/d6e20751abba47749bdcb9b9e47dc70eb8b97a82
X-GitHub-Login: Rovanion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/slurm-exporter.nix  | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/servers/monitoring/prometheus/slurm-exporter.nix

diff --git a/pkgs/servers/monitoring/prometheus/slurm-exporter.nix b/pkgs/servers/monitoring/prometheus/slurm-exporter.nix
new file mode 100644
index 000000000000..a1e07a1ba355
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/slurm-exporter.nix
@@ -0,0 +1,28 @@
+{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
+
+buildGoModule rec {
+  pname = "slurm-exporter";
+  version = "0.18";
+
+  src = fetchFromGitHub {
+    owner = "rovanion";
+    repo = "prometheus-slurm-exporter";
+    rev = version;
+    sha256 = "052g9q4ma0dsggxb3pajl9ml4293xfv10ani0qlrzh20n22j5kva";
+  };
+
+  vendorSha256 = "sha256:0g3wmb5i0d97yv98921apw5w4vgd5w9zqlqvsq918v136bpyzf9y";
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) slurm; };
+
+  checkPhase = ''
+    make unittest
+  '';
+
+  meta = with lib; {
+    description = "A Prometheus stats exporter for the Slurm cluster manager. ";
+    homepage = "https://github.com/rovanion/prometheus-slurm-exporter";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ rovanion ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73b42d95b288..c67a58364d0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18145,6 +18145,7 @@ in
   prometheus-redis-exporter = callPackage ../servers/monitoring/prometheus/redis-exporter.nix { };
   prometheus-rabbitmq-exporter = callPackage ../servers/monitoring/prometheus/rabbitmq-exporter.nix { };
   prometheus-rtl_433-exporter = callPackage ../servers/monitoring/prometheus/rtl_433-exporter.nix { };
+  prometheus-slurm-exporter = callPackage ../servers/monitoring/prometheus/slurm-exporter.nix { };
   prometheus-smokeping-prober = callPackage ../servers/monitoring/prometheus/smokeping-prober.nix { };
   prometheus-snmp-exporter = callPackage ../servers/monitoring/prometheus/snmp-exporter.nix { };
   prometheus-sql-exporter = callPackage ../servers/monitoring/prometheus/sql-exporter.nix { };
