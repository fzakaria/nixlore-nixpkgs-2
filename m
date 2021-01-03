From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-mpd-exporter: init at 0.1.0
Date: Sun, 03 Jan 2021 19:52:00 +0000
Message-ID: <108342.patch.1402c588cb66@nixpkgs.nixlore.dev>
In-Reply-To: <108342@nixpkgs.nixlore.dev>
References: <108342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108342/commits/1402c588cb66d7e2c8a83b9137f6ee90a4c5f9de
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../monitoring/prometheus/mpd-exporter.nix    | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 32 insertions(+)
 create mode 100644 pkgs/servers/monitoring/prometheus/mpd-exporter.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 1fd85c66f843..011f03379491 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -36,6 +36,7 @@ let
     "mikrotik"
     "minio"
     "modemmanager"
+    "mpd"
     "nextcloud"
     "nginx"
     "nginxlog"
diff --git a/pkgs/servers/monitoring/prometheus/mpd-exporter.nix b/pkgs/servers/monitoring/prometheus/mpd-exporter.nix
new file mode 100644
index 000000000000..b9ccb345e1be
--- /dev/null
+++ b/pkgs/servers/monitoring/prometheus/mpd-exporter.nix
@@ -0,0 +1,30 @@
+{ stdenv
+, rustPlatform
+, fetchgit
+, pkg-config
+, openssl
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "prometheus-mpd-exporter";
+  version = "0.1.0";
+
+  src = fetchgit {
+    url = "https://git.beyermatthi.as/prometheus-mpd-exporter";
+    rev = "$v{version}";
+    sha256 = "0nizmz29b64cywamfhfwwjbsfb3n9nb2dndl35li9z4v67lb5khi";
+  };
+
+  cargoSha256 = "0snrfcjawla9ra40x22w5zrr8xnsyhlyj21di8gp5wzf0yj1a9n1";
+
+  nativeBuildInputs = [ pkg-config openssl ];
+
+  meta = with stdenv.lib; {
+    description = "Export mpd metrics to prometheus";
+    homepage = "https://git.beyermatthi.as/prometheus-mpd-exporter";
+    license = with licenses; [ gpl2.0 ];
+    maintainers = with maintainers; [ matthiasbeyer ];
+  };
+}
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb49cde2e6bb..ff6abcaad830 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18207,6 +18207,7 @@ in
   prometheus-mikrotik-exporter = callPackage ../servers/monitoring/prometheus/mikrotik-exporter.nix { };
   prometheus-minio-exporter = callPackage ../servers/monitoring/prometheus/minio-exporter { };
   prometheus-modemmanager-exporter = callPackage ../servers/monitoring/prometheus/modemmanager-exporter.nix { };
+  prometheus-mpd-exporter = callPackage ../servers/monitoring/prometheus/mpd-exporter.nix { };
   prometheus-mysqld-exporter = callPackage ../servers/monitoring/prometheus/mysqld-exporter.nix { };
   prometheus-nextcloud-exporter = callPackage ../servers/monitoring/prometheus/nextcloud-exporter.nix { };
   prometheus-nginx-exporter = callPackage ../servers/monitoring/prometheus/nginx-exporter.nix { };
