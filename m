From: "sammypanda" <38725335+sammypanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alternative-toolbar: init at 0.20.3
Date: Wed, 21 Jun 2023 08:08:04 +0000
Message-ID: <238911.patch.bf38b9363621@nixpkgs.nixlore.dev>
In-Reply-To: <238911@nixpkgs.nixlore.dev>
References: <238911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238911/commits/bf38b936362139c246e9857b00f528fcc33c14c3
X-GitHub-Login: sammypanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../alternative-toolbar/default.nix           | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/applications/audio/rhythmbox/extensions/alternative-toolbar/default.nix

diff --git a/pkgs/applications/audio/rhythmbox/extensions/alternative-toolbar/default.nix b/pkgs/applications/audio/rhythmbox/extensions/alternative-toolbar/default.nix
new file mode 100644
index 000000000000..d526e8254b46
--- /dev/null
+++ b/pkgs/applications/audio/rhythmbox/extensions/alternative-toolbar/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, rhythmbox, pkg-config, which, intltool, glib, gst_all_1, gtk3, libpeas, gobject-introspection, autoconf, automake, python3 }:
+
+stdenv.mkDerivation rec {
+    name = "rhythmbox-extension-alternative-toolbar";
+    version = "0.20.3";
+
+    src = fetchFromGitHub {
+        owner = "fossfreedom";
+        repo = "alternative-toolbar";
+        rev = "v${version}";
+        sha256 = "sha256-8bNCVGuRK2ZTlG3yrQeJF+gg9K8lthvIVnw3Gk1CBaQ=";
+    };
+
+    nativeBuildInputs = [ pkg-config which intltool glib gst_all_1.gstreamer gst_all_1.gst-plugins-base gtk3 libpeas gobject-introspection autoconf automake python3 python3.pkgs.pygobject3 rhythmbox ];
+
+    buildPhase = ''
+        ./autogen.sh --prefix=$out
+        make
+        make install
+    '';
+
+    # # package needs more work done to integrate with rhythmbox: 
+    # # - not sure how to join the $out of this package with the main rhythmbox one or link the relevant things to the home folder.
+    #
+    # installPhase = ''
+    # '';
+}
\ No newline at end of file
