From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speedtest-exporter: resolve let in, format
Date: Sun, 09 Apr 2023 01:36:14 +0000
Message-ID: <225367.patch.3c789e134960@nixpkgs.nixlore.dev>
In-Reply-To: <225367@nixpkgs.nixlore.dev>
References: <225367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225367/commits/3c789e1349609fe7a0b80341559a5ba1130a0142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../prometheus/speedtest-exporter.nix         | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/speedtest-exporter.nix b/pkgs/servers/monitoring/prometheus/speedtest-exporter.nix
index 04f6581338ca..68af021d4c17 100644
--- a/pkgs/servers/monitoring/prometheus/speedtest-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/speedtest-exporter.nix
@@ -1,25 +1,22 @@
 { lib, buildGoModule, fetchFromGitHub }:
-let
+
+buildGoModule {
   pname = "speedtest_exporter";
   version = "0.3.2";
 
   src = fetchFromGitHub {
-      owner = "nlamirault";
-      repo = "speedtest_exporter";
-      rev = "7364db62b98ab2736405c7cde960698ab5b688bf";
-      sha256 = "WIMDv63sHyZVw3Ct5LFXCIufj7sU2H81n+hT/NiPMeQ=";
-    };
-
-in buildGoModule rec {
-  inherit pname version src;
+    owner = "nlamirault";
+    repo = "speedtest_exporter";
+    rev = "7364db62b98ab2736405c7cde960698ab5b688bf";
+    sha256 = "WIMDv63sHyZVw3Ct5LFXCIufj7sU2H81n+hT/NiPMeQ=";
+  };
 
   vendorSha256 = "Lm73pZzdNZv7J+vKrtQXxm4HiAuB9lugKT/oanmD0HM=";
 
   meta = with lib; {
-      license = licenses.asl20;
-      homepage = "https://github.com/nlamirault/speedtest_exporter";
-      description = "Prometheus exporter for Speedtest metrics";
-      maintainers = with maintainers; [ jonaenz ];
-      platforms = platforms.unix;
+    license = licenses.asl20;
+    homepage = "https://github.com/nlamirault/speedtest_exporter";
+    description = "Prometheus exporter for Speedtest metrics";
+    maintainers = with maintainers; [ jonaenz ];
   };
 }
