From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-fronius-exporter: init at 0.10.0
Date: Sun, 23 Apr 2023 19:20:10 +0000
Message-ID: <227865.patch.79db54a9929e@nixpkgs.nixlore.dev>
In-Reply-To: <227865@nixpkgs.nixlore.dev>
References: <227865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227865/commits/79db54a9929e88a919bb8b4d04fb381957831bf6
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/fronius-exporter.nix           | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/servers/monitoring/prometheus/fronius-exporter.nix

diff --git a/pkgs/servers/monitoring/prometheus/fronius-exporter.nix b/pkgs/servers/monitoring/prometheus/fronius-exporter.nix
new file mode 100644
index 000000000000..33ab0d3ee021
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/fronius-exporter.nix
@@ -0,0 +1,26 @@
+{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
+
+buildGoModule rec {
+  pname = "fronius-exporter";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "ccremer";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-BRCs7FNoZZLk7uvRNgPEJBhof1C+GCM4Pqb8HHZoZGY=";
+  };
+
+  vendorHash = "sha256-yNZk0Lb0mduhqVvG4+5Z+bV/ssQh8ujhjBvBDgToBho=";
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) fronius; };
+
+  meta = with lib; {
+    description = "Fronius Symo Photovoltaics exporter for prometheus";
+    homepage = "https://github.com/ccremer/fronius-exporter";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      _0x4A6F
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5a45e24f885..1d03fb08480c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26195,6 +26195,7 @@ with pkgs;
   prometheus-fastly-exporter = callPackage ../servers/monitoring/prometheus/fastly-exporter.nix { };
   prometheus-flow-exporter = callPackage ../servers/monitoring/prometheus/flow-exporter.nix { };
   prometheus-fritzbox-exporter = callPackage ../servers/monitoring/prometheus/fritzbox-exporter.nix { };
+  prometheus-fronius-exporter = callPackage ../servers/monitoring/prometheus/fronius-exporter.nix { };
   prometheus-gitlab-ci-pipelines-exporter = callPackage ../servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix { };
   prometheus-graphite-exporter = callPackage ../servers/monitoring/prometheus/graphite-exporter.nix { };
   prometheus-haproxy-exporter = callPackage ../servers/monitoring/prometheus/haproxy-exporter.nix { };
