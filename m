From: "Jonathan Strickland" <djanatyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-wakatime-exporter: init at 0.1.0
Date: Thu, 07 Jan 2021 12:53:33 +0000
Message-ID: <108665.patch.d55e41053968@nixpkgs.nixlore.dev>
In-Reply-To: <108665@nixpkgs.nixlore.dev>
References: <108665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108665/commits/d55e4105396886448bdd3800e493b637071cc9e4
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/wakatime-exporter.nix          | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/servers/monitoring/prometheus/wakatime-exporter.nix

diff --git a/pkgs/servers/monitoring/prometheus/wakatime-exporter.nix b/pkgs/servers/monitoring/prometheus/wakatime-exporter.nix
new file mode 100644
index 000000000000..0d9dcec76106
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/wakatime-exporter.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  name = "wakatime-exporter";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "MacroPower";
+    repo = "wakatime_exporter";
+    rev = version;
+    sha256 = "14gbpm3kdhrk53xvlivsgzj048gkjv2pl1cmqqji56z1gp5kxfs7";
+  };
+
+  vendorSha256 = null;
+
+  meta = with stdenv.lib; {
+    description = "A Prometheus exporter for Wakatime statistics";
+    homepage = "https//github.com/MacroPower/wakatime_exporter";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ djanatyn ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30ab4e774a81..960399761dae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17806,6 +17806,7 @@ in
   prometheus-wireguard-exporter = callPackage ../servers/monitoring/prometheus/wireguard-exporter.nix {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
+  prometheus-wakatime-exporter = callPackage ../servers/monitoring/prometheus/wakatime-exporter.nix { };
   prometheus-xmpp-alerts = callPackage ../servers/monitoring/prometheus/xmpp-alerts.nix {
     pythonPackages = python3Packages;
   };
