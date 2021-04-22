From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Removed unsed argument (glib)
Date: Thu, 22 Apr 2021 20:43:17 +0000
Message-ID: <120265.patch.7f0fc8c4941d@nixpkgs.nixlore.dev>
In-Reply-To: <120265@nixpkgs.nixlore.dev>
References: <120265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120265/commits/7f0fc8c4941d3369e92bb7858677ca204e14b1c4
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/virt-manager/default.nix   |  2 +-
 .../python-modules/smbus2/default.nix         | 31 +++++++++++++++++++
 2 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/smbus2/default.nix

diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index 5a45b1c20aaf..bca995265248 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -1,7 +1,7 @@
 { lib, fetchurl, python3Packages, intltool, file
 , wrapGAppsHook, gtk-vnc, vte, avahi, dconf
 , gobject-introspection, libvirt-glib, system-libvirt
-, gsettings-desktop-schemas, glib, libosinfo, gnome3
+, gsettings-desktop-schemas, libosinfo, gnome3
 , gtksourceview4, docutils
 , spiceSupport ? true, spice-gtk ? null
 , cpio, e2fsprogs, findutils, gzip
diff --git a/pkgs/development/python-modules/smbus2/default.nix b/pkgs/development/python-modules/smbus2/default.nix
new file mode 100644
index 000000000000..6cf0fff48996
--- /dev/null
+++ b/pkgs/development/python-modules/smbus2/default.nix
@@ -0,0 +1,31 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, cffi
+, pytestCheckHook
+, pyserial
+}:
+
+buildPythonPackage rec {
+  pname = "smbus2";
+  version = "0.4.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "16yaawaz5r08cscvq5nsy2c46fzhh8i2sn7jf91ygi3nkdcynxk2";
+  };
+
+  propagatedBuildInputs = [ cffi ];
+
+  installCheckPhase = ''
+    # we want to import the installed module that also contains the compiled library
+    rm -rf smbus
+  '';
+
+  meta = with lib; {
+    description = "A drop-in replacement for smbus-cffi/smbus-python in pure Python";
+    homepage = "https://github.com/kplindegaard/smbus2";
+    license = licenses.mit;
+    platforms = platforms.linux;
+  };
+}
