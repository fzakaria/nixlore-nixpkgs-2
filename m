From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-aggregate-exporter: init at 3.0.0
Date: Sun, 18 Dec 2022 13:27:03 +0000
Message-ID: <206703.patch.d1b9e0a550d8@nixpkgs.nixlore.dev>
In-Reply-To: <206703@nixpkgs.nixlore.dev>
References: <206703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206703/commits/d1b9e0a550d822262f93af37536decebc532fe2f
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/aggregate-exporter.nix         | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/servers/monitoring/prometheus/aggregate-exporter.nix

diff --git a/pkgs/servers/monitoring/prometheus/aggregate-exporter.nix b/pkgs/servers/monitoring/prometheus/aggregate-exporter.nix
new file mode 100644
index 000000000000..4d127fcef655
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/aggregate-exporter.nix
@@ -0,0 +1,38 @@
+{ lib, buildGoModule, fetchFromGitHub, nixosTests, fetchpatch
+}:
+buildGoModule rec {
+  pname = "prometheus-aggregate-exporter";
+  version = "3.0.0";
+
+  patches = [(fetchpatch {
+    url = "https://github.com/kampka/prometheus-aggregate-exporter/commit/723520f41773fff9ff1c0d0db71c0f3aa4ce55d1.patch";
+    sha256 = "sha256-j2niNPsL9y7g0bZ/LRSNSU2neKrTzcUcsuwiR+xQ7sI=";
+  })];
+
+  src = fetchFromGitHub {
+    owner = "warmans";
+    repo = "prometheus-aggregate-exporter";
+    rev = "v${version}";
+    sha256 = "sha256-514Ti07HQLBife2lqGmISsAgN+EJLF8KLL7rwBG6Amo=";
+  };
+
+  vendorSha256 = "sha256-EejTaOq/25q5cA10IiWFOhB0GplnS4oiKSjt7DJAo/I=";
+
+  postBuild = ''
+    mv $GOPATH/bin/cmd $GOPATH/bin/aggregate_exporter
+    rm $GOPATH/bin/fixture
+  '';
+  ldflags = [
+    "-X main.Version=${version}"
+  ];
+  doCheck = false;
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) aggregate; };
+
+  meta = with lib; {
+    description = "Aggregate prometheus exporters into a single endpoint";
+    homepage = "https://github.com/warmans/prometheus-aggregate-exporter";
+    changelog = "https://github.com/warmans/prometheus-aggregate-exporter/releases";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ccdec4f5573..ef62a3e6e92b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24524,6 +24524,7 @@ with pkgs;
   prom2json = callPackage ../servers/monitoring/prometheus/prom2json.nix { };
   prometheus = callPackage ../servers/monitoring/prometheus { };
   prometheus-alertmanager = callPackage ../servers/monitoring/prometheus/alertmanager.nix { };
+  prometheus-aggregate-exporter = callPackage ../servers/monitoring/prometheus/aggregate-exporter.nix { };
   prometheus-apcupsd-exporter = callPackage ../servers/monitoring/prometheus/apcupsd-exporter.nix { };
   prometheus-artifactory-exporter = callPackage ../servers/monitoring/prometheus/artifactory-exporter.nix { };
   prometheus-aws-s3-exporter = callPackage ../servers/monitoring/prometheus/aws-s3-exporter.nix { };
