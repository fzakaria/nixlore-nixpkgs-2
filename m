From: "Jordan Doyle" <jordan@doyle.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tilt: 0.11.3 -> 0.16.1, move to buildGoModule
Date: Sat, 25 Jul 2020 15:47:49 +0000
Message-ID: <93827.patch.0fdcf74c719a@nixpkgs.nixlore.dev>
In-Reply-To: <93827@nixpkgs.nixlore.dev>
References: <93827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93827/commits/0fdcf74c719af4d53ea5ad1d415b2922d04cc58e
X-GitHub-Login: w4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/tilt/default.nix       | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/cluster/tilt/default.nix b/pkgs/applications/networking/cluster/tilt/default.nix
index 13f2c3d9bd9e..06e38a8b5954 100644
--- a/pkgs/applications/networking/cluster/tilt/default.nix
+++ b/pkgs/applications/networking/cluster/tilt/default.nix
@@ -1,24 +1,23 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoModule, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "tilt";
   /* Do not use "dev" as a version. If you do, Tilt will consider itself
-     running in development environment and try to serve assets from the
-     source tree, which is not there once build completes.  */
-  version = "0.11.3";
+    running in development environment and try to serve assets from the
+    source tree, which is not there once build completes.  */
+  version = "0.16.1";
 
   src = fetchFromGitHub {
-    owner  = "windmilleng";
+    owner  = "tilt-dev";
     repo   = pname;
     rev    = "v${version}";
-    sha256 = "035czgr0rn6gcv24vnlr35n9yvy0fwq4spdzsc76gfxckcbcmzz0";
+    sha256 = "0h3kaq22kg03gi6iffp471ap272lch8x566w7cq25hcdq78hq2v7";
   };
-
-  goPackagePath = "github.com/windmilleng/tilt";
+  vendorSha256 = "1yzqkmjacvzabhw7l70pf3fqkxjd4r1vjniaakwf5k3mr7sj077n";
 
   subPackages = [ "cmd/tilt" ];
 
-  buildFlagsArray = ("-ldflags=-X main.version=${version} -X main.date=2020-01-25");
+  buildFlagsArray = [ "-ldflags=-X main.version=${version} -X main.date=2020-07-23" ];
 
   meta = with stdenv.lib; {
     description = "Local development tool to manage your developer instance when your team deploys to Kubernetes in production";
