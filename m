From: "Luke Gorrie" <luke@nuddy.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openswitcher: init at 0.5.0
Date: Sat, 12 Mar 2022 08:03:37 +0000
Message-ID: <163789.patch.334496f9cd81@nixpkgs.nixlore.dev>
In-Reply-To: <163789@nixpkgs.nixlore.dev>
References: <163789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163789/commits/334496f9cd81e17d52ef185e75f07db7244b989e
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/openswitcher/default.nix            | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/applications/video/openswitcher/default.nix

diff --git a/pkgs/applications/video/openswitcher/default.nix b/pkgs/applications/video/openswitcher/default.nix
new file mode 100644
index 000000000000..a6e8e52114a1
--- /dev/null
+++ b/pkgs/applications/video/openswitcher/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, fetchgit
+, gtk3
+, glib
+, gobject-introspection
+, meson
+, pkg-config
+, python3
+, stdenv
+, libhandy
+, ninja
+}:
+
+stdenv.mkDerivation rec {
+  name = "openswitcher-${version}";
+  version="0.5.0";
+
+  src = fetchgit {
+    url = "https://git.sr.ht/~martijnbraam/pyatem";
+    rev = "${version}";
+    sha256 = "a7XdoPpFARx4wKt6osTb4WZpFsG4o+/R1+x83dDB3AQ=";
+  };
+
+  buildInputs = [
+    gtk3
+    libhandy
+  ];
+
+  postPatch = ''
+    # FIXME: Is the postinstall script important? it doesn't work.
+    #patchShebangs build-aux/meson/postinstall.py
+    sed -i -e '/build-aux\/meson\/postinstall\.py/d' meson.build
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    glib
+    gobject-introspection
+    python3.pkgs.pygobject3
+  ];
+
+  meta = with lib; {
+    description = "Open Switcher (for Blackmagic ATEM video mixers)";
+    homepage = "https://openswitcher.org/";
+    license = licenses.lgpl3;
+    broken = true;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2880d70e645..8c0eaed9e827 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8480,6 +8480,8 @@ with pkgs;
 
   opensnitch-ui = libsForQt5.callPackage ../tools/networking/opensnitch/ui.nix { };
 
+  openswitcher = callPackage ../applications/video/openswitcher { };
+
   obexfs = callPackage ../tools/bluetooth/obexfs { };
 
   obexftp = callPackage ../tools/bluetooth/obexftp { };
