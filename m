From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfprint-tod: 1.90.7+git20210222+tod1 -> 1.94.3+tod1
Date: Mon, 04 Jul 2022 16:49:46 +0000
Message-ID: <180145.patch.4d4856dd1736@nixpkgs.nixlore.dev>
In-Reply-To: <180145@nixpkgs.nixlore.dev>
References: <180145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180145/commits/4d4856dd1736144ac3215cc7007ba2297016e784
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfprint-2-tod1-vfs0090/default.nix      |  1 +
 .../libraries/libfprint-tod/default.nix       | 21 +++----------------
 pkgs/tools/security/fprintd/tod.nix           | 17 +--------------
 3 files changed, 5 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix b/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
index 840f8e227153..141bfe7027c4 100644
--- a/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
+++ b/pkgs/development/libraries/libfprint-2-tod1-vfs0090/default.nix
@@ -38,5 +38,6 @@ stdenv.mkDerivation {
     license = licenses.lgpl21Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ valodim ];
+    broken = true;
   };
 }
diff --git a/pkgs/development/libraries/libfprint-tod/default.nix b/pkgs/development/libraries/libfprint-tod/default.nix
index bffafc5e44f4..00793cead581 100644
--- a/pkgs/development/libraries/libfprint-tod/default.nix
+++ b/pkgs/development/libraries/libfprint-tod/default.nix
@@ -5,33 +5,18 @@
 
 # for the curious, "tod" means "Touch OEM Drivers" meaning it can load
 # external .so's.
-libfprint.overrideAttrs ({ postPatch ? "", mesonFlags ? [], ... }: let
-  version = "1.90.7+git20210222+tod1";
-in  {
+libfprint.overrideAttrs (_: rec {
   pname = "libfprint-tod";
-  inherit version;
+  version = "1.94.3+tod1";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "3v1n0";
     repo = "libfprint";
     rev = "v${version}";
-    sha256 = "0cj7iy5799pchyzqqncpkhibkq012g3bdpn18pfb19nm43svhn4j";
+    sha256 = "sha256-rtkZ1q5A8MxaDjrdVCqLUUuA6v1ob07v95/U9wV+ydk=";
   };
 
-  mesonFlags = [
-    # Include virtual drivers for fprintd tests
-    "-Ddrivers=all"
-    "-Dudev_hwdb_dir=${placeholder "out"}/lib/udev/hwdb.d"
-  ];
-
-
-  postPatch = ''
-    ${postPatch}
-    patchShebangs ./tests/*.py ./tests/*.sh
-  '';
-
-
   meta = with lib; {
     homepage = "https://gitlab.freedesktop.org/3v1n0/libfprint";
     description = "A library designed to make it easy to add support for consumer fingerprint readers, with support for loaded drivers";
diff --git a/pkgs/tools/security/fprintd/tod.nix b/pkgs/tools/security/fprintd/tod.nix
index 4900124f8d19..b3c2291539b5 100644
--- a/pkgs/tools/security/fprintd/tod.nix
+++ b/pkgs/tools/security/fprintd/tod.nix
@@ -3,19 +3,4 @@
 , libfprint-tod
 }:
 
-(fprintd.override { libfprint = libfprint-tod; }).overrideAttrs (oldAttrs:
-  let
-    pname = "fprintd-tod";
-    version = "1.90.9";
-  in
-  {
-    inherit pname version;
-
-    src = fetchFromGitLab {
-      domain = "gitlab.freedesktop.org";
-      owner = "libfprint";
-      repo = "${oldAttrs.pname}";
-      rev = "v${version}";
-      sha256 = "sha256-rOTVThHOY/Q2IIu2RGiv26UE2V/JFfWWnfKZQfKl5Mg=";
-    };
-  })
+fprintd.override { libfprint = libfprint-tod; }
