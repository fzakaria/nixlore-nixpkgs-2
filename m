From: =?utf-8?q?Teo_Klestrup_R=C3=B6ijezon?= <teo@nullable.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] istioctl: bundle release metadata
Date: Wed, 29 Jul 2020 09:51:02 +0000
Message-ID: <94164.patch.76856fc3334e@nixpkgs.nixlore.dev>
In-Reply-To: <94164@nixpkgs.nixlore.dev>
References: <94164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94164/commits/76856fc3334edfc59c3b9652b92f1dbaea3de1b2
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for `istioctl version` to return the correct info, and for
`istioctl install` to default to the correct Docker images.
---
 .../networking/cluster/istioctl/default.nix           | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/networking/cluster/istioctl/default.nix b/pkgs/applications/networking/cluster/istioctl/default.nix
index 60dc2119ac50..e4197a50ef15 100644
--- a/pkgs/applications/networking/cluster/istioctl/default.nix
+++ b/pkgs/applications/networking/cluster/istioctl/default.nix
@@ -14,11 +14,22 @@ buildGoModule rec {
 
   nativeBuildInputs = [ go-bindata ];
 
+  # Bundle charts
   preBuild = ''
     patchShebangs operator/scripts
     operator/scripts/create_assets_gen.sh
   '';
 
+  # Bundle release metadata
+  buildFlagsArray = let
+    attrs = [
+      "istio.io/pkg/version.buildVersion=${version}"
+      "istio.io/pkg/version.buildStatus=Nix"
+      "istio.io/pkg/version.buildTag=${version}"
+      "istio.io/pkg/version.buildHub=docker.io/istio"
+    ];
+  in ["-ldflags=${lib.concatMapStringsSep " " (attr: "-X ${attr}") attrs}"];
+
   subPackages = [ "istioctl/cmd/istioctl" ];
 
   meta = with lib; {
