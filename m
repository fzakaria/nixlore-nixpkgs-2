From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ibus-engines.stt-vosk: init at 0.2.0
Date: Fri, 05 Aug 2022 13:10:30 +0000
Message-ID: <185255.patch.316ca7739ce8@nixpkgs.nixlore.dev>
In-Reply-To: <185255@nixpkgs.nixlore.dev>
References: <185255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185255/commits/316ca7739ce8cf0ffe30528a792e58a48d5d7142
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-engines/ibus-stt-vosk/default.nix    | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/ibus-engines/ibus-stt-vosk/default.nix

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-stt-vosk/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-stt-vosk/default.nix
new file mode 100644
index 000000000000..23b4ece4da53
--- /dev/null
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-stt-vosk/default.nix
@@ -0,0 +1,69 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, gst_all_1
+, gst-vosk
+, ibus
+, pango
+, gtk4
+, libadwaita
+, python3
+, gobject-introspection
+, wrapGAppsHook4
+, desktop-file-utils
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ibus-stt-vosk";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "PhilippeRo";
+    repo = "IBus-Speech-To-Text";
+    rev = version;
+    sha256 = "K3l9glsnaX0G/O/kXUlh6KpQ/dr2mipRqSOdjOhoROM=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection # for setup hook
+    wrapGAppsHook4
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base # for audioconvert
+    gst_all_1.gst-plugins-good # for pulsesrc
+    gst-vosk
+    ibus
+    pango
+    gtk4
+    libadwaita
+    (python3.withPackages (ps: [
+      ps.pygobject3
+      ps.gst-python
+      ps.babel
+      (ps.toPythonModule ibus)
+    ]))
+  ];
+
+  postPatch = ''
+    substituteInPlace engine/meson.build --replace 'meson.project_license()' 'meson.project_license()[0]'
+    patchShebangs build-aux/meson_post_install.py
+  '';
+
+  meta = with lib; {
+    isIbusEngine = true;
+    description = "Speech to text IBus engine using VOSK";
+    homepage = "https://github.com/PhilippeRo/IBus-Speech-To-Text";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9b0fda3eb76..10408100986b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5113,6 +5113,8 @@ with pkgs;
 
     rime = callPackage ../tools/inputmethods/ibus-engines/ibus-rime { };
 
+    stt-vosk = callPackage ../tools/inputmethods/ibus-engines/ibus-stt-vosk { };
+
     table = callPackage ../tools/inputmethods/ibus-engines/ibus-table { };
 
     table-chinese = callPackage ../tools/inputmethods/ibus-engines/ibus-table-chinese {
