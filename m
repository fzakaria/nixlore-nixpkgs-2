From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dockutil 2.0.5 -> 3.0.2
Date: Wed, 06 Apr 2022 07:01:18 +0000
Message-ID: <167488.patch.d3ab7e7ca6a9@nixpkgs.nixlore.dev>
In-Reply-To: <167488@nixpkgs.nixlore.dev>
References: <167488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167488/commits/d3ab7e7ca6a90604bbb13e0bdb6f687a2a7f92db
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implement required changes to dockutil to handle newer version of package: 3.0.2
---
 pkgs/os-specific/darwin/dockutil/default.nix | 30 +++++++++++---------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/os-specific/darwin/dockutil/default.nix b/pkgs/os-specific/darwin/dockutil/default.nix
index d937ce8fd12a..a2de9ea56260 100644
--- a/pkgs/os-specific/darwin/dockutil/default.nix
+++ b/pkgs/os-specific/darwin/dockutil/default.nix
@@ -1,25 +1,29 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib, stdenv, fetchurl, xar, cpio, pbzx }:
 
 stdenv.mkDerivation rec {
   pname = "dockutil";
-  version = "2.0.5";
+  version = "3.0.2";
 
-  src = fetchFromGitHub {
-    owner  = "kcrawford";
-    repo   = "dockutil";
-    rev    = version;
-    sha256 = "sha256-8tDkueCTCtvxc7owp3K9Tsrn4hL79CM04zBNv7AcHgA=";
-  };
+  src = fetchurl {
+      url    = "https://github.com/kcrawford/dockutil/releases/download/${version}/dockutil-${version}.pkg";
+      sha256 = "175137ea747e83ed221d60b18b712b256ed31531534cde84f679487d337668fd";
+    };
 
   dontBuild = true;
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ xar cpio ];
 
-    mkdir -p $out/bin
-    install -Dm755 scripts/dockutil -t $out/bin
+  unpackPhase = ''
+    xar -x -f $src
+  '';
 
-    runHook postInstall
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/usr/local/bin
+    mv ./Payload ./Payload.gz
+    gzip -cd ./Payload.gz | cpio -idm
+    cp ./usr/local/bin/dockutil $out/usr/local/bin
+    ln -rs $out/usr/local/bin/dockutil $out/bin/dockutil
   '';
 
   meta = with lib; {
