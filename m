From: "Andrew Morgan" <1342360+anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bitwig-studio: add libjpeg as a dependency
Date: Sat, 19 Nov 2022 03:02:47 +0000
Message-ID: <201847.patch.8c076b055c1a@nixpkgs.nixlore.dev>
In-Reply-To: <201847@nixpkgs.nixlore.dev>
References: <201847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201847/commits/8c076b055c1a1f2c58f794cdcea3ef9e1f6035f0
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bitwig-studio requires libjpeg (with libjpeg8 compatibility) to convert jpeg images
into user colour palettes.
---
 pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix | 3 +++
 pkgs/top-level/all-packages.nix                          | 4 +++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
index 14baa6457996..b10f3fa262ac 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
@@ -11,6 +11,7 @@
 , lib
 , libglvnd
 , libjack2
+, libjpeg
 , libxkbcommon
 , makeWrapper
 , pipewire
@@ -49,6 +50,8 @@ stdenv.mkDerivation rec {
     gtk3
     libglvnd
     libjack2
+    # libjpeg8 is required for converting jpeg's to colour palettes
+    libjpeg
     libxcb
     libXcursor
     libX11
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41ff5fb69f59..f5155e05b06e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27553,7 +27553,9 @@ with pkgs;
     inherit bitwig-studio1;
   };
   bitwig-studio3 =  callPackage ../applications/audio/bitwig-studio/bitwig-studio3.nix { };
-  bitwig-studio4 =  callPackage ../applications/audio/bitwig-studio/bitwig-studio4.nix { };
+  bitwig-studio4 =  callPackage ../applications/audio/bitwig-studio/bitwig-studio4.nix {
+    libjpeg = libjpeg.override { enableJpeg8 = true; };
+  };
 
   bitwig-studio = bitwig-studio4;
 
