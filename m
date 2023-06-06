From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-domain-exporter: 1.17.1 -> 1.21.1
Date: Tue, 06 Jun 2023 19:21:48 +0000
Message-ID: <236331.patch.780c57e7cf69@nixpkgs.nixlore.dev>
In-Reply-To: <236331@nixpkgs.nixlore.dev>
References: <236331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236331/commits/780c57e7cf693b914788fe224e4d388c5e2e318d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 974a6582256abceca841d0206d4b4deb462ee8ee)
---
 .../monitoring/prometheus/domain-exporter.nix      | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/domain-exporter.nix b/pkgs/servers/monitoring/prometheus/domain-exporter.nix
index 6fffc192e27d..8cd81146010c 100644
--- a/pkgs/servers/monitoring/prometheus/domain-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/domain-exporter.nix
@@ -2,24 +2,16 @@
 
 buildGoModule rec {
   pname = "domain-exporter";
-  version = "1.17.1";
+  version = "1.21.1";
 
   src = fetchFromGitHub {
     owner = "caarlos0";
     repo = "domain_exporter";
     rev = "v${version}";
-    hash = "sha256-18r+jUdVcv7hA9KdWkgvu2tNUIGf9f1uj2cwwMDnAs8=";
+    hash = "sha256-qZle54BxKdPuVFNEGmXBNU93yF/MESUnW1a24BRxlZ8=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/caarlos0/domain_exporter/commit/32815b0956056c5c14313d0b860d1e9db754e545.patch";
-      hash = "sha256-iEYnJ4BU+MWQd0BgKmRb8RNj/lH2V/Z9uwFS2muR4Go=";
-      name = "sg_domains.patch";
-    })
-  ];
-
-  vendorSha256 = "sha256-LHs2DSLNe+E3NUXZS7TV5M53ueUbCjjNM87UPRTaCpo=";
+  vendorHash = "sha256-UO4fCJD3PldU2wQ9264OLKHP10c0pKPsOc/8gP5ddW4=";
 
   doCheck = false; # needs internet connection
 
