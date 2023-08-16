From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nvidia-video-sdk: Remove
Date: Wed, 16 Aug 2023 17:52:20 +0000
Message-ID: <249582.patch.1d4dbdd07b91@nixpkgs.nixlore.dev>
In-Reply-To: <249582@nixpkgs.nixlore.dev>
References: <249582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249582/commits/1d4dbdd07b91290c00ef31392cefa390a27d7104
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @Gerg-L, this removes the nvidia-video-sdk, which has
unavailable source for multiple years by now (as mentioned in
https://github.com/NixOS/nixpkgs/pull/249582#issuecomment-1681992643)

Suggested-by: Gerg-L <GregLeyda@proton.me>
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../libraries/nvidia-video-sdk/default.nix    | 28 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 30 deletions(-)
 delete mode 100644 pkgs/development/libraries/nvidia-video-sdk/default.nix

diff --git a/pkgs/development/libraries/nvidia-video-sdk/default.nix b/pkgs/development/libraries/nvidia-video-sdk/default.nix
deleted file mode 100644
index ab674833ebfc..000000000000
--- a/pkgs/development/libraries/nvidia-video-sdk/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, stdenv, fetchurl, unzip }:
-
-stdenv.mkDerivation rec {
-  pname = "nvidia-video-sdk";
-  version = "6.0.1";
-
-  src = fetchurl {
-    url = "https://developer.nvidia.com/video-sdk-601";
-    name = "nvidia_video_sdk_${version}.zip";
-    sha256 = "08h1vnqsv22js9v3pyim5yb80z87baxb7s2g5gsvvjax07j7w8h5";
-  };
-
-  nativeBuildInputs = [ unzip ];
-
-  # We only need the header files. The library files are
-  # in the nvidia_x11 driver.
-  installPhase = ''
-    mkdir -p $out/include
-    cp -R Samples/common/inc/* $out/include
-  '';
-
-  meta = with lib; {
-    description = "The NVIDIA Video Codec SDK";
-    homepage = "https://developer.nvidia.com/nvidia-video-codec-sdk";
-    license = licenses.unfree;
-  };
-}
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fae85630591e..7868366af2fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24086,8 +24086,6 @@ with pkgs;
 
   nvidia-vaapi-driver = lib.hiPrio (callPackage ../development/libraries/nvidia-vaapi-driver { });
 
-  nvidia-video-sdk = callPackage ../development/libraries/nvidia-video-sdk { };
-
   nvidia-optical-flow-sdk = callPackage ../development/libraries/nvidia-optical-flow-sdk { };
 
   nvidia-system-monitor-qt = libsForQt5.callPackage ../tools/system/nvidia-system-monitor-qt { };
