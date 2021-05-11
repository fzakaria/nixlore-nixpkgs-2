From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/29] prometheus-node-exporter: 1.0.1 -> 1.1.2
Date: Tue, 11 May 2021 20:57:38 +0000
Message-ID: <122637.patch.117e2d44fcd1@nixpkgs.nixlore.dev>
In-Reply-To: <122637@nixpkgs.nixlore.dev>
References: <122637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122637/commits/117e2d44fcd1297586fd266bd7908bef57ee5b0b
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/node-exporter.nix    | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/node-exporter.nix b/pkgs/servers/monitoring/prometheus/node-exporter.nix
index 42ccb91017fc..ea351db83f48 100644
--- a/pkgs/servers/monitoring/prometheus/node-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/node-exporter.nix
@@ -1,23 +1,27 @@
-{ lib, buildGoPackage, fetchFromGitHub, nixosTests }:
+{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "node_exporter";
-  version = "1.0.1";
+  version = "1.1.2";
   rev = "v${version}";
 
-  goPackagePath = "github.com/prometheus/node_exporter";
-
   src = fetchFromGitHub {
     inherit rev;
     owner = "prometheus";
     repo = "node_exporter";
-    sha256 = "1r0xx81r9v019fl0iv078yl21ndhb356y7s7zx171zi02k7a4p2l";
+    sha256 = "1kz52zhsm0xx63vczzplj15hli4i22qfxl08grb7m50bqk651j1n";
   };
 
+  vendorSha256 = "05lr2ln87902bwamw4l3rrk2j9sdgv1pcvxyvzbga64rymi9dmjb";
+
   # FIXME: tests fail due to read-only nix store
   doCheck = false;
 
-  buildFlagsArray = ''
+  excludedPackages = [ "docs/node-mixin" ];
+
+  buildFlagsArray = let
+    goPackagePath = "github.com/prometheus/node_exporter";
+  in ''
     -ldflags=
         -X ${goPackagePath}/vendor/github.com/prometheus/common/version.Version=${version}
         -X ${goPackagePath}/vendor/github.com/prometheus/common/version.Revision=${rev}
