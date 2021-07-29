From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] influxdb-exporter: format, cleanup
Date: Thu, 29 Jul 2021 12:16:30 +0000
Message-ID: <131944.patch.a2758d5a99c3@nixpkgs.nixlore.dev>
In-Reply-To: <131944@nixpkgs.nixlore.dev>
References: <131944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131944/commits/a2758d5a99c3ed85763481476bac4f39e5c68ec9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/influxdb-exporter.nix          | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/influxdb-exporter.nix b/pkgs/servers/monitoring/prometheus/influxdb-exporter.nix
index 65ec5ff69b41..35c67af92b12 100644
--- a/pkgs/servers/monitoring/prometheus/influxdb-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/influxdb-exporter.nix
@@ -14,17 +14,15 @@ buildGoModule rec {
 
   vendorSha256 = null;
 
-  buildFlagsArray = let
-    goPackagePath = "github.com/prometheus/influxdb_exporter";
-  in ''
-    -ldflags=
-        -s -w
-        -X github.com/prometheus/common/version.Version=${version}
-        -X github.com/prometheus/common/version.Revision=${rev}
-        -X github.com/prometheus/common/version.Branch=unknown
-        -X github.com/prometheus/common/version.BuildUser=nix@nixpkgs
-        -X github.com/prometheus/common/version.BuildDate=unknown
-  '';
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/prometheus/common/version.Version=${version}"
+    "-X github.com/prometheus/common/version.Revision=${rev}"
+    "-X github.com/prometheus/common/version.Branch=unknown"
+    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
+    "-X github.com/prometheus/common/version.BuildDate=unknown"
+  ];
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) influxdb; };
 
@@ -33,6 +31,5 @@ buildGoModule rec {
     homepage = "https://github.com/prometheus/influxdb_exporter";
     license = licenses.asl20;
     maintainers = with maintainers; [ hexa ];
-    platforms = platforms.unix;
   };
 }
