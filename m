From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] mousai: init at 0.2.0
Date: Sat, 24 Apr 2021 11:25:30 +0000
Message-ID: <120515.patch.d735f0fb1b32@nixpkgs.nixlore.dev>
In-Reply-To: <120515@nixpkgs.nixlore.dev>
References: <120515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120515/commits/d735f0fb1b322fdffaf4b79e324651e1edf04bae
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mousai/default.nix | 66 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/applications/audio/mousai/default.nix

diff --git a/pkgs/applications/audio/mousai/default.nix b/pkgs/applications/audio/mousai/default.nix
new file mode 100644
index 000000000000..4ce979dde9d7
--- /dev/null
+++ b/pkgs/applications/audio/mousai/default.nix
@@ -0,0 +1,66 @@
+{ fetchurl
+, stdenv
+, meson
+, ninja
+, pkgconfig
+, python3
+, wrapGAppsHook
+, gobject-introspection
+, gtk3
+, desktop-file-utils
+, libhandy
+, gst_all_1
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "mousai";
+  version = "0.2.0";
+  strictDeps = false;
+  format = "other";
+
+  src = fetchurl {
+    url = "https://github.com/SeaDve/Mousai/archive/refs/tags/v${version}.tar.gz";
+    sha256 = "1lzlrj1q2vcg6k9gilxj2b3z6d0iaqwn60iwi48v5blwjdaqr96v";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+    wrapGAppsHook
+    gobject-introspection
+    python3
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    gtk3
+    gobject-introspection
+    libhandy
+  ] ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-good
+    gst-plugins-ugly
+    gst-plugins-base
+  ]);
+
+  propagatedBuildInputs = with python3.pkgs; [
+    pygobject3
+    gst-python
+    requests
+  ];
+
+  postPatch = ''
+    chmod +x build-aux/meson/postinstall.py
+    patchShebangs build-aux/meson/postinstall.py
+  '';
+
+  meta = with lib; {
+    description = "Simple application for identifying songs";
+    homepage = "https://github.com/SeaDve/Mousai";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ onny ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 362511394123..8a804e99c811 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24320,6 +24320,8 @@ in
 
   motif = callPackage ../development/libraries/motif { };
 
+  mousai = callPackage ../applications/audio/mousai { };
+
   mozjpeg = callPackage ../applications/graphics/mozjpeg { };
 
   easytag = callPackage ../applications/audio/easytag { };
