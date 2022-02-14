From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exportarr: init at 1.0.0
Date: Mon, 14 Feb 2022 15:56:32 +0000
Message-ID: <160002.patch.1cf8ad26f35e@nixpkgs.nixlore.dev>
In-Reply-To: <160002@nixpkgs.nixlore.dev>
References: <160002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160002/commits/1cf8ad26f35eb9a9946ce272e9457c72118ac7e4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/onedr0p/exportarr/releases/tag/v1.0.0
---
 .../monitoring/prometheus/exportarr.nix       | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/servers/monitoring/prometheus/exportarr.nix

diff --git a/pkgs/servers/monitoring/prometheus/exportarr.nix b/pkgs/servers/monitoring/prometheus/exportarr.nix
new file mode 100644
index 000000000000..672d6bf5cfad
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/exportarr.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+let
+  pname = "exportarr";
+  version = "1.0.0";
+in
+buildGoModule {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "onedr0p";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-KpMHrAQQuUDS7+Am2JPV8PXFvyNOotDLBvhVWYokmFs=";
+  };
+
+  vendorSha256 ="sha256:08fqj9w265q9w7ns7ni85v7jjd4c763v7y2xyvlzrw8lff9rjdc8";
+
+  meta = with lib; {
+    description = "AIO Prometheus Exporter for Sonarr, Radarr or Lidarr";
+    homepage = "https://github.com/onedr0p/exportarr";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7bd3080f591..20e3c81f6fee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21702,6 +21702,7 @@ with pkgs;
 
   postgresql_jdbc = callPackage ../development/java-modules/postgresql_jdbc { };
 
+  exportarr = callPackage ../servers/monitoring/prometheus/exportarr.nix { };
   prom2json = callPackage ../servers/monitoring/prometheus/prom2json.nix { };
   prometheus = callPackage ../servers/monitoring/prometheus { };
   prometheus-alertmanager = callPackage ../servers/monitoring/prometheus/alertmanager.nix { };
