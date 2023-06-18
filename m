From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phlare: 0.5.1 -> 0.6.1
Date: Sun, 18 Jun 2023 11:28:00 +0000
Message-ID: <238401.patch.84d4a19c5cc8@nixpkgs.nixlore.dev>
In-Reply-To: <238401@nixpkgs.nixlore.dev>
References: <238401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238401/commits/84d4a19c5cc898572a1b7bfd96ae4650172e0503
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/phlare/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/phlare/default.nix b/pkgs/servers/monitoring/phlare/default.nix
index 286463c1bef7..35d6d5fd80cf 100644
--- a/pkgs/servers/monitoring/phlare/default.nix
+++ b/pkgs/servers/monitoring/phlare/default.nix
@@ -2,23 +2,23 @@
 
 buildGoModule rec {
   pname = "phlare";
-  version = "0.5.1";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     rev = "v${version}";
     owner = "grafana";
     repo = "phlare";
-    sha256 = "sha256-q7y3sZMI1Kk7Ar0ER8RoU1Y7xAhFh89y/mzESjLrxcM=";
+    sha256 = "sha256-iaNwOV8XP6H8DDs2HcOIIl8sNM6Xi5VsRxSb80mvvLo=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-Oz1qV+3sB0pOWGEMtp7mgMR9Ljd0rd9oa6NJO2azTJg=";
+  vendorHash = "sha256-y8IWS5OQkDYRTt5xOzzbjb1ya6AiFtvAc0YNH99KZBA=";
 
   ldflags = let
     prefix = "github.com/grafana/phlare/pkg/util/build";
   in [
     "-s" "-w"
-    # https://github.com/grafana/phlare/blob/v0.5.1/Makefile#L32
+    # https://github.com/grafana/phlare/blob/v0.6.1/Makefile#L32
     "-X ${prefix}.Version=${version}"
     "-X ${prefix}.Branch=v${version}"
     "-X ${prefix}.Revision=v${version}"
