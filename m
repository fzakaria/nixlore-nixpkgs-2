From: "Janik H" <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-junos-tynany-exporter: init at 1.2.0
Date: Thu, 01 Jun 2023 17:50:54 +0000
Message-ID: <235423.patch.4867c95675f6@nixpkgs.nixlore.dev>
In-Reply-To: <235423@nixpkgs.nixlore.dev>
References: <235423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235423/commits/4867c95675f644890e1a6cb84fd9519e52e75c2e
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/junos-tynany-exporter.nix      | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/servers/monitoring/prometheus/junos-tynany-exporter.nix

diff --git a/pkgs/servers/monitoring/prometheus/junos-tynany-exporter.nix b/pkgs/servers/monitoring/prometheus/junos-tynany-exporter.nix
new file mode 100644
index 000000000000..f8bdb766572d
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/junos-tynany-exporter.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "junos-tynany-exporter";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "tynany";
+    repo = "junos_exporter";
+    rev = "v${version}";
+    hash = "sha256-UiewIXNdGxvQ8U3GU50gitr//qoxc4tZwU7yMLIHXrU=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    description = "Prometheus Exporter for Junos Devices";
+    homepage = "https://github.com/tynany/junos_exporter";
+    license = licenses.mit;
+    maintainers = with maintainers; [ janik ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d5a674fb8a6..906f93b2f4f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26151,6 +26151,7 @@ with pkgs;
   prometheus-jitsi-exporter = callPackage ../servers/monitoring/prometheus/jitsi-exporter.nix { };
   prometheus-jmx-httpserver = callPackage ../servers/monitoring/prometheus/jmx-httpserver.nix {  };
   prometheus-json-exporter = callPackage ../servers/monitoring/prometheus/json-exporter.nix { };
+  prometheus-junos-tynany-exporter = callPackage ../servers/monitoring/prometheus/junos-tynany-exporter.nix { };
   prometheus-kea-exporter = callPackage ../servers/monitoring/prometheus/kea-exporter.nix { };
   prometheus-keylight-exporter = callPackage ../servers/monitoring/prometheus/keylight-exporter.nix { };
   prometheus-knot-exporter = callPackage ../servers/monitoring/prometheus/knot-exporter.nix { };
