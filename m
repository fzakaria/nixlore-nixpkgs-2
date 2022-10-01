From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workrave: 1.10.31 -> 1.10.50
Date: Sat, 01 Oct 2022 00:52:28 +0000
Message-ID: <193798.patch.a1a408ea17a8@nixpkgs.nixlore.dev>
In-Reply-To: <193798@nixpkgs.nixlore.dev>
References: <193798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193798/commits/a1a408ea17a863a34e5ca95d8254113e26d3857f
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/workrave/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/workrave/default.nix b/pkgs/applications/misc/workrave/default.nix
index d092a910912a..07cece74a281 100644
--- a/pkgs/applications/misc/workrave/default.nix
+++ b/pkgs/applications/misc/workrave/default.nix
@@ -3,14 +3,19 @@
 , libICE, libSM, libXScrnSaver, libXtst, cheetah
 , gobject-introspection, glib, glibmm, gtkmm3, atk, pango, pangomm, cairo
 , cairomm , dbus, dbus-glib, gdome2, gstreamer, gst-plugins-base
-, gst-plugins-good, libsigcxx }:
+, gst-plugins-good
+, libsigcxx
+, boost
+, python3
+, python310Packages
+}:
 
 stdenv.mkDerivation rec {
   pname = "workrave";
-  version = "1.10.31";
+  version = "1.10.50";
 
   src = fetchFromGitHub {
-    sha256 = "0v2mx2idaxlsyv5w66b7pknlill9j9i2gqcs3vq54gak7ix9fj1p";
+    sha256 = "sha256-fSUfgk0PmiteVQis+0NmMMZXBe/377X2k9oS2yp2Qzo=";
     rev = with lib;
       "v" + concatStringsSep "_" (splitVersion version);
     repo = "workrave";
@@ -24,6 +29,9 @@ stdenv.mkDerivation rec {
     libICE libSM libXScrnSaver libXtst cheetah
     gobject-introspection glib glibmm gtkmm3 atk pango pangomm cairo cairomm
     dbus dbus-glib gdome2 gstreamer gst-plugins-base gst-plugins-good libsigcxx
+    boost
+    python3
+    python310Packages.jinja2
   ];
 
   preConfigure = "./autogen.sh";
