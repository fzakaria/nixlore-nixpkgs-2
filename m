From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esbuild: 0.14.47 -> 0.14.48
Date: Sat, 02 Jul 2022 01:47:20 +0000
Message-ID: <179854.patch.d5423b92bc4e@nixpkgs.nixlore.dev>
In-Reply-To: <179854@nixpkgs.nixlore.dev>
References: <179854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179854/commits/d5423b92bc4eb0a8fa5be1f5d558f1e917412be6
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/evanw/esbuild/releases/tag/v0.14.48
---
 pkgs/development/tools/esbuild/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/esbuild/default.nix b/pkgs/development/tools/esbuild/default.nix
index a1989084ad52..ec909eddb648 100644
--- a/pkgs/development/tools/esbuild/default.nix
+++ b/pkgs/development/tools/esbuild/default.nix
@@ -2,17 +2,19 @@
 
 buildGoModule rec {
   pname = "esbuild";
-  version = "0.14.47";
+  version = "0.14.48";
 
   src = fetchFromGitHub {
     owner = "evanw";
     repo = "esbuild";
     rev = "v${version}";
-    sha256 = "sha256-4T+kH8aDIN18lGkduHUTg+kXjU3JZRvmzXsT2gVNar4=";
+    sha256 = "sha256-ziZOIPBIUGyuS3SEKKAYDH7Tv1mLOegw9YqTpGV2plI=";
   };
 
   vendorSha256 = "sha256-QPkBR+FscUc3jOvH7olcGUhM6OW4vxawmNJuRQxPuGs=";
 
+  subPackages = [ "cmd/esbuild" ];
+
   ldflags = [ "-s" "-w" ];
 
   meta = with lib; {
