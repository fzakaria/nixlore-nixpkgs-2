From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyroscope: init at 1.1.0
Date: Tue, 29 Aug 2023 20:04:37 +0000
Message-ID: <252205.patch.d058371ab87f@nixpkgs.nixlore.dev>
In-Reply-To: <252205@nixpkgs.nixlore.dev>
References: <252205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252205/commits/d058371ab87fbb41e8eb9ec51be7e7bc758b2588
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/pyroscope/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/servers/monitoring/pyroscope/default.nix

diff --git a/pkgs/servers/monitoring/pyroscope/default.nix b/pkgs/servers/monitoring/pyroscope/default.nix
new file mode 100644
index 0000000000000..01fb69a3a45cc
--- /dev/null
+++ b/pkgs/servers/monitoring/pyroscope/default.nix
@@ -0,0 +1,42 @@
+{ lib, stdenv, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "pyroscope";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    rev = "v${version}";
+    owner = "grafana";
+    repo = "pyroscope";
+    hash = "sha256-XLqrQ5E4SWouqsqaHM3TXXODVK3Mhgbl3yeCq4oI8us=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-b/AeiSD88UL/5ax+Gvu6CSjUbXd62oneyi6PActI9YI=";
+
+  ldflags = let
+    prefix = "github.com/grafana/pyroscope/pkg/util/build";
+  in [
+    "-s" "-w"
+    # https://github.com/grafana/pyroscope/blob/v1.1.0/Makefile#L30
+    "-X ${prefix}.Version=${version}"
+    "-X ${prefix}.Branch=v${version}"
+    "-X ${prefix}.Revision=v${version}"
+    "-X ${prefix}.BuildUser=nix"
+    "-X ${prefix}.BuildDate=1980-01-01T00:00:00Z"
+  ];
+
+  subPackages = [
+    "cmd/pyroscope"
+    "cmd/profilecli"
+  ];
+
+  meta = with lib; {
+    description = "Grafana Pyroscope is an open source database that provides fast, scalable, highly available, and efficient storage and querying of profiling data.";
+    license = licenses.agpl3;
+    homepage = "https://grafana.com/oss/pyroscope";
+    changelog = "https://github.com/grafana/pyroscope/releases/tag/v${version}";
+    maintainers = with maintainers; [ cathalmullan ];
+    mainProgram = "pyroscope";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e58d68f01b84..51568292e09b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26596,6 +26596,8 @@ with pkgs;
 
   phlare = callPackage ../servers/monitoring/phlare { };
 
+  pyroscope = callPackage ../servers/monitoring/pyroscope { };
+
   grafana_reporter = callPackage ../servers/monitoring/grafana-reporter { };
 
   grafana-image-renderer = callPackage ../servers/monitoring/grafana-image-renderer { };
