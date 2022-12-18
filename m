From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-ipsec-exporter: init at 0.4.0
Date: Sun, 18 Dec 2022 11:43:38 +0000
Message-ID: <206694.patch.127caa18f0b5@nixpkgs.nixlore.dev>
In-Reply-To: <206694@nixpkgs.nixlore.dev>
References: <206694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206694/commits/127caa18f0b59e691e498d27a43afc3d43ca272b
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/ipsec-exporter.nix  | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/servers/monitoring/prometheus/ipsec-exporter.nix

diff --git a/pkgs/servers/monitoring/prometheus/ipsec-exporter.nix b/pkgs/servers/monitoring/prometheus/ipsec-exporter.nix
new file mode 100644
index 000000000000..82d9956dccad
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/ipsec-exporter.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  makeWrapper,
+  buildGoModule,
+  fetchFromGitHub,
+  libreswan,
+  nixosTests,
+}:
+buildGoModule rec {
+  pname = "ipsec-exporter";
+  version = "0.4.0";
+  rev = "v${version}";
+
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "dennisstritzke";
+    repo = "ipsec_exporter";
+    sha256 = "sha256-t094iWEVhjxHj55yVDafsz/C8kYgLrWz8QQxRzHXEKU=";
+  };
+
+  vendorSha256 = "sha256-Bwmz/LLCWdtcl5PfvyMjlT68vBvgWvKeGIsMNw6tMhw=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/ipsec_exporter --prefix PATH : ${lib.makeBinPath [ libreswan ]}
+  '';
+
+  meta = with lib; {
+    description = "Prometheus exporter for IPsec metrics.";
+    homepage = "https://github.com/dennisstritzke/ipsec_exporter";
+    changelog = "https://github.com/dennisstritzke/ipsec_exporter/blob/master/CHANGELOG.md";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ccdec4f5573..5b8b5022e4a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24543,6 +24543,7 @@ with pkgs;
   prometheus-haproxy-exporter = callPackage ../servers/monitoring/prometheus/haproxy-exporter.nix { };
   prometheus-influxdb-exporter = callPackage ../servers/monitoring/prometheus/influxdb-exporter.nix { };
   prometheus-ipmi-exporter = callPackage ../servers/monitoring/prometheus/ipmi-exporter.nix { };
+  prometheus-ipsec-exporter = callPackage ../servers/monitoring/prometheus/ipsec-exporter.nix { };
   prometheus-jitsi-exporter = callPackage ../servers/monitoring/prometheus/jitsi-exporter.nix { };
   prometheus-jmx-httpserver = callPackage ../servers/monitoring/prometheus/jmx-httpserver.nix {  };
   prometheus-json-exporter = callPackage ../servers/monitoring/prometheus/json-exporter.nix { };
