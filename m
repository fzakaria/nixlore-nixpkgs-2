From: "Pavel Shirshov" <pshirshov@eml.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome.mutter: apply x11 fractional scaling patch from ubuntu
Date: Sun, 12 Sep 2021 18:26:13 +0000
Message-ID: <137556.patch.20e43eb7bac9@nixpkgs.nixlore.dev>
In-Reply-To: <137556@nixpkgs.nixlore.dev>
References: <137556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137556/commits/20e43eb7bac9eefadaa4291ec285de4e3a805163
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/core/mutter/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/core/mutter/default.nix b/pkgs/desktops/gnome/core/mutter/default.nix
index 3336cfab730e..9a2588e789dc 100644
--- a/pkgs/desktops/gnome/core/mutter/default.nix
+++ b/pkgs/desktops/gnome/core/mutter/default.nix
@@ -1,4 +1,5 @@
 { fetchurl
+, fetchpatch
 , substituteAll
 , runCommand
 , lib
@@ -63,6 +64,12 @@ let self = stdenv.mkDerivation rec {
       src = ./fix-paths.patch;
       inherit zenity;
     })
+
+    # https://salsa.debian.org/gnome-team/mutter/-/blob/ubuntu/master/debian/patches/x11-Add-support-for-fractional-scaling-using-Randr.patch
+    (fetchpatch {
+      url = "https://salsa.debian.org/gnome-team/mutter/-/raw/91d9bdafd5d624fe1f40f4be48663014830eee78/debian/patches/x11-Add-support-for-fractional-scaling-using-Randr.patch";
+      sha256 = "m6PKjVxhGVuzsMBVA82UyJ6Cb1s6SMI0eRooa+F2MY8=";
+    })
   ];
 
   mesonFlags = [
@@ -137,7 +144,7 @@ let self = stdenv.mkDerivation rec {
     libdir = "${self}/lib/mutter-8";
 
     tests = {
-      libdirExists = runCommand "mutter-libdir-exists" {} ''
+      libdirExists = runCommand "mutter-libdir-exists" { } ''
         if [[ ! -d ${self.libdir} ]]; then
           echo "passthru.libdir should contain a directory, “${self.libdir}” is not one."
           exit 1
