From: =?utf-8?q?Teo_Klestrup_R=C3=B6ijezon?= <teo@nullable.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] istioctl: bundle charts
Date: Wed, 29 Jul 2020 09:51:01 +0000
Message-ID: <94164.patch.0f23e0b661d2@nixpkgs.nixlore.dev>
In-Reply-To: <94164@nixpkgs.nixlore.dev>
References: <94164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94164/commits/0f23e0b661d26199118f18d65cca9ab1d2f1c64d
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #94163
---
 .../applications/networking/cluster/istioctl/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/istioctl/default.nix b/pkgs/applications/networking/cluster/istioctl/default.nix
index 90ce1d82f490..60dc2119ac50 100644
--- a/pkgs/applications/networking/cluster/istioctl/default.nix
+++ b/pkgs/applications/networking/cluster/istioctl/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, go-bindata }:
 
 buildGoModule rec {
   pname = "istioctl";
@@ -12,6 +12,13 @@ buildGoModule rec {
   };
   vendorSha256 = "15l9z2a8p46jvmkl0vvm6s196mlics0qgmpm3yq3bn6cqnybdsij";
 
+  nativeBuildInputs = [ go-bindata ];
+
+  preBuild = ''
+    patchShebangs operator/scripts
+    operator/scripts/create_assets_gen.sh
+  '';
+
   subPackages = [ "istioctl/cmd/istioctl" ];
 
   meta = with lib; {
