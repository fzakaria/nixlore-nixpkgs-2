From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phlare: 0.3.0 -> 0.5.1
Date: Sat, 25 Feb 2023 01:29:06 +0000
Message-ID: <218128.patch.26c256b671a4@nixpkgs.nixlore.dev>
In-Reply-To: <218128@nixpkgs.nixlore.dev>
References: <218128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218128/commits/26c256b671a446fdcea96e931fc8b514fe2cc795
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/phlare/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/phlare/default.nix b/pkgs/servers/monitoring/phlare/default.nix
index 2730686bdc81..286463c1bef7 100644
--- a/pkgs/servers/monitoring/phlare/default.nix
+++ b/pkgs/servers/monitoring/phlare/default.nix
@@ -2,23 +2,23 @@
 
 buildGoModule rec {
   pname = "phlare";
-  version = "0.3.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     rev = "v${version}";
     owner = "grafana";
     repo = "phlare";
-    sha256 = "sha256-z1PT5chkpHQJPziY7bGf6W1X5uezL6E2GUV6w/NlyFk=";
+    sha256 = "sha256-q7y3sZMI1Kk7Ar0ER8RoU1Y7xAhFh89y/mzESjLrxcM=";
   };
 
   proxyVendor = true;
-  vendorSha256 = "sha256-KJbh+M9jYxUW9akVBHZoB/mtOHWpMPtlwIgC9fu+NYY=";
+  vendorHash = "sha256-Oz1qV+3sB0pOWGEMtp7mgMR9Ljd0rd9oa6NJO2azTJg=";
 
   ldflags = let
     prefix = "github.com/grafana/phlare/pkg/util/build";
   in [
     "-s" "-w"
-    # https://github.com/grafana/phlare/blob/v0.3.0/Makefile#L32
+    # https://github.com/grafana/phlare/blob/v0.5.1/Makefile#L32
     "-X ${prefix}.Version=${version}"
     "-X ${prefix}.Branch=v${version}"
     "-X ${prefix}.Revision=v${version}"
