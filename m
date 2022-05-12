From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: Pin 4.0.3 for Darwin
Date: Thu, 12 May 2022 09:23:35 +0000
Message-ID: <172676.patch.9922b757db89@nixpkgs.nixlore.dev>
In-Reply-To: <172676@nixpkgs.nixlore.dev>
References: <172676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172676/commits/9922b757db898d696bd2ea6e7ba688830c8b3657
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's better to have a slightly older version than a completely broken build on Darwin.

Build requires >= 10.13 SDK https://github.com/NixOS/nixpkgs/issues/101229
> Undefined symbols for architecture x86_64: "_utimensat"
---
 .../virtualization/podman/default.nix         | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
index 0c9ecf7e4d8f..c973c82767b3 100644
--- a/pkgs/applications/virtualization/podman/default.nix
+++ b/pkgs/applications/virtualization/podman/default.nix
@@ -15,15 +15,26 @@
 , nixosTests
 }:
 
-buildGoModule rec {
+let
+  # requires >= 10.13 SDK https://github.com/NixOS/nixpkgs/issues/101229
+  # Undefined symbols for architecture x86_64: "_utimensat"
+  attrs = if stdenv.isDarwin then {
+    version = "4.0.3";
+    sha256 = "sha256-o/CIs+3LnbaUUpOQI1hijrxH7f1qBnrQw56TJ18jKQw=";
+  } else {
+    version = "4.1.0";
+    sha256 = "sha256-3MR4ZhkhMLAK3KHu7JEV9z1/wlyCkxfx1i267TGxwt8=";
+  };
+
+in buildGoModule {
   pname = "podman";
-  version = "4.1.0";
+  inherit (attrs) version;
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "podman";
-    rev = "v${version}";
-    sha256 = "sha256-3MR4ZhkhMLAK3KHu7JEV9z1/wlyCkxfx1i267TGxwt8=";
+    rev = "v${attrs.version}";
+    inherit (attrs) sha256;
   };
 
   vendorSha256 = null;
@@ -97,8 +108,5 @@ buildGoModule rec {
     changelog = "https://github.com/containers/podman/blob/v${version}/RELEASE_NOTES.md";
     license = licenses.asl20;
     maintainers = with maintainers; [ marsam ] ++ teams.podman.members;
-    # requires >= 10.13 SDK https://github.com/NixOS/nixpkgs/issues/101229
-    # Undefined symbols for architecture x86_64: "_utimensat"
-    broken = stdenv.isDarwin && stdenv.isx86_64;
   };
 }
