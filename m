From: "horhik" <horhik@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Revert "Add Fabla. An open-source LV2 drum sampler plugin instrument"
Date: Sun, 19 Sep 2021 08:30:02 +0000
Message-ID: <138505.patch.a2f7b9243177@nixpkgs.nixlore.dev>
In-Reply-To: <138505@nixpkgs.nixlore.dev>
References: <138505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138505/commits/a2f7b9243177486b58718dff5cf63e86e60edf57
X-GitHub-Login: Horhik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 737594b1aa267fecf4ea70bec519c30f638508d0.
---
 maintainers/maintainer-list.nix           |  6 --
 pkgs/applications/audio/fabla/default.nix | 68 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 76 deletions(-)
 delete mode 100644 pkgs/applications/audio/fabla/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b516ab8568f0..bdce9f9c93ed 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12572,11 +12572,5 @@
     github = "mbprtpmnr";
     githubId = 88109321;
   };
-  horhik = {
-    name = "horhik";
-    email = "horhik@tuta.io";
-    github = "horhik";
-    githubId = 46262811;
-  };
 
 }
diff --git a/pkgs/applications/audio/fabla/default.nix b/pkgs/applications/audio/fabla/default.nix
deleted file mode 100644
index 735d9bac7c9d..000000000000
--- a/pkgs/applications/audio/fabla/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ lib, stdenv
-, fetchFromGitHub
-, meson
-, ninja
-, pkg-config
-, jack2
-, cairo
-, liblo
-, libsndfile
-, libsamplerate
-, ntk
-, cmake
-, lv2
-, gnumake
-, libXdmcp
-, libxcb
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fabla";
-  version = "1.3.2";
-
-  src = fetchTarball {
-#    owner = "openAVproductions";
-#    repo = "openAV-Luppp";
-#    rev = "release-${version}";
-    url = "https://github.com/openAVproductions/openAV-Fabla/tarball/master";
-    sha256 = "1f6sh7y855xvhcnc9r73pdxnldwcs6f9ssvbypkwi5alkfa9zf14";
-  };
-
-#  configurePhase = ''
-#
-#   mkdir build
-#   cd build
-#   cmake ..
-#  '';
-# buildPhase = ''
-#   make -j4
-#   make install
-#   '';
-#
-  nativeBuildInputs = [
-    cmake
-    gnumake
-    pkg-config
-  ];
-
-  buildInputs = [
-#    openav_ctlra
-    lv2
-    jack2
-    cairo
-    liblo
-    libsndfile
-    libsamplerate
-    ntk
-    libXdmcp
-    libxcb
-  ];
-
-  meta = with lib; {
-    homepage = "http://openavproductions.com/fabla/"; 
-    description = "Fabla is an open-source LV2 drum sampler plugin instrument.";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ prusnak horhik];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8ddefe30d9d..3e0ea4643cf5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24657,8 +24657,6 @@ with pkgs;
 
   giada = callPackage ../applications/audio/giada {};
 
-  fabla = callPackage ../applications/audio/fabla {};
-
   giara = callPackage ../applications/networking/giara { };
 
   gitit = callPackage ../applications/misc/gitit {};
