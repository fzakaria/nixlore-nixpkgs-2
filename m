From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] beats: buildGoPackage -> buildGoModule
Date: Mon, 30 Aug 2021 03:50:19 +0000
Message-ID: <136137.patch.9f5bb2bbd253@nixpkgs.nixlore.dev>
In-Reply-To: <136137@nixpkgs.nixlore.dev>
References: <136137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136137/commits/9f5bb2bbd253ea16d35c03ae380f04879bef5062
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/logging/beats/7.x.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
index dd1f606d43d3..99a79fecedc5 100644
--- a/pkgs/misc/logging/beats/7.x.nix
+++ b/pkgs/misc/logging/beats/7.x.nix
@@ -1,7 +1,7 @@
-{ lib, fetchFromGitHub, elk7Version, buildGoPackage, libpcap, nixosTests, systemd }:
+{ lib, fetchFromGitHub, elk7Version, buildGoModule, libpcap, nixosTests, systemd }:
 
-let beat = package: extraArgs: buildGoPackage (rec {
-  name = "${package}-${version}";
+let beat = package: extraArgs: buildGoModule (rec {
+  pname = package;
   version = elk7Version;
 
   src = fetchFromGitHub {
@@ -11,7 +11,7 @@ let beat = package: extraArgs: buildGoPackage (rec {
     sha256 = "sha256-zr0a0LBR4G9okS2pUixDYtYZ0yCp4G6j08jx/zlIKOA=";
   };
 
-  goPackagePath = "github.com/elastic/beats";
+  vendorSha256 = "sha256-xmw432vY1T2EixkDcXdGrnMdc8fYOI4R2lEjbkav3JQ=";
 
   subPackages = [ package ];
 
