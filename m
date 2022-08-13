From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] grafana: 7.5.11 -> 7.5.12
Date: Sat, 13 Aug 2022 14:57:38 +0000
Message-ID: <186456.patch.583ab1d48d3f@nixpkgs.nixlore.dev>
In-Reply-To: <186456@nixpkgs.nixlore.dev>
References: <186456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186456/commits/583ab1d48d3f9a167ca0c9a0ca0da75c0e477111
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2021-43813[1], a directory-traversal vulnerability for
`.md`-files (for authenticated users only).

ChangeLog: https://github.com/grafana/grafana/releases/tag/v7.5.12

[1] https://nvd.nist.gov/vuln/detail/CVE-2021-43813
---
 pkgs/servers/monitoring/grafana/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 61eaa6d1a93c..f9af6c18dfc0 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "grafana";
-  version = "7.5.11";
+  version = "7.5.12";
 
   excludedPackages = "\\(release_publisher\\|macaron\\)";
 
@@ -10,12 +10,12 @@ buildGoModule rec {
     rev = "v${version}";
     owner = "grafana";
     repo = "grafana";
-    sha256 = "sha256-iwZeTzcXHbc3w7V53h14JAlGEJEW0mJqVtJ/2mj2DLo=";
+    sha256 = "sha256-/Xlxvo44W+YFw8e34LkLZPAgrMGYNWOxzYf9giRkCwg=";
   };
 
   srcStatic = fetchurl {
     url = "https://dl.grafana.com/oss/release/grafana-${version}.linux-amd64.tar.gz";
-    sha256 = "sha256-MkTQztSNLelybJo71tXwjBtqCB1CZlQB4DP8SjHFfV0=";
+    sha256 = "sha256-i+U5BC9HXyZqxZSh4lEtYjHB6MgsDlLRh4dpKRz+S2w=";
   };
 
   vendorSha256 = "sha256-Y+qMmGwZk0NKPvO9VqRDOg8RcSoAgiXRZU/St8BnVgA=";
