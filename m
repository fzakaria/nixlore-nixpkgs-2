From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-bindata-assetfs: 20160814-e1a2a7e -> unstable-2022-04-12
Date: Tue, 03 Jan 2023 03:26:19 +0000
Message-ID: <208836.patch.5afd4f691d29@nixpkgs.nixlore.dev>
In-Reply-To: <208836@nixpkgs.nixlore.dev>
References: <208836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208836/commits/5afd4f691d29e3ab918cca9a5d7fe69f51937a87
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/go-bindata-assetfs/default.nix         | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/go-bindata-assetfs/default.nix b/pkgs/development/tools/go-bindata-assetfs/default.nix
index 5131436e0248..ea6ba727d738 100644
--- a/pkgs/development/tools/go-bindata-assetfs/default.nix
+++ b/pkgs/development/tools/go-bindata-assetfs/default.nix
@@ -1,18 +1,20 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "go-bindata-assetfs";
-  version = "20160814-${rev}";
-  rev = "e1a2a7e";
-  goPackagePath = "github.com/elazarl/go-bindata-assetfs";
+  version = "unstable-2022-04-12";
 
   src = fetchFromGitHub {
-    inherit rev;
     owner = "elazarl";
     repo = "go-bindata-assetfs";
-    sha256 = "0b6q8h9fwpgpkvml1j87wq9174g7px1dmskhm884drpvswda2djk";
+    rev = "de3be3ce9537d87338bf26ac211d02d4fa568bb8";
+    hash = "sha256-yQgIaTl06nmIu8BfmQzrvEnlPQ2GQ/2nnvTmYXCL1oI=";
   };
 
+  vendorHash = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
+
+  ldflags = [ "-s" "-w" ];
+
   meta = with lib; {
     description = "Serve embedded files from jteeuwen/go-bindata";
     license = licenses.bsd2;
