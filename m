From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ibus-engines.stt: init at unstable-2017-12-30
Date: Sat, 21 May 2022 08:13:39 +0000
Message-ID: <173847.patch.b008f3d65991@nixpkgs.nixlore.dev>
In-Reply-To: <173847@nixpkgs.nixlore.dev>
References: <173847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173847/commits/b008f3d6599155edf0e96444f8b8ced6a4464198
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-engines/ibus-stt/default.nix         | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/ibus-engines/ibus-stt/default.nix

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-stt/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-stt/default.nix
new file mode 100644
index 000000000000..5b070ae0154b
--- /dev/null
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-stt/default.nix
@@ -0,0 +1,61 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
+, gst_all_1
+, gst-deepspeech
+, ibus
+, pango
+, python3
+, gobject-introspection
+, wrapGAppsHook
+, unstableGitUpdater
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ibus-deepspeech";
+  version = "unstable-2017-12-30";
+
+  src = fetchFromGitHub {
+    owner = "Elleo";
+    repo = "ibus-deepspeech";
+    rev = "3ea7c537e60e3ff66c566355c2b365febc91a91a";
+    sha256 = "51rSPqen40drSfB60q/unc2EbX5lgJnPCIRoH4qq/AM=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    gobject-introspection # for setup hook
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-good
+    gst-deepspeech
+    ibus
+    pango
+    (python3.withPackages (ps: [
+      ps.pygobject3
+      ps.gst-python
+      (ps.toPythonModule ibus)
+    ]))
+  ];
+
+  passthru = {
+    updateScript = unstableGitUpdater {
+      url = "${src.meta.homepage}.git";
+    };
+  };
+
+  meta = with lib; {
+    isIbusEngine = true;
+    description = "IBus plugin to allow any Linux application to make use of speech recognition";
+    homepage = "https://github.com/Elleo/ibus-deepspeech";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 23b9a4d40187..f62c36cea410 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4778,6 +4778,8 @@ with pkgs;
 
     rime = callPackage ../tools/inputmethods/ibus-engines/ibus-rime { };
 
+    stt = callPackage ../tools/inputmethods/ibus-engines/ibus-stt { };
+
     table = callPackage ../tools/inputmethods/ibus-engines/ibus-table { };
 
     table-chinese = callPackage ../tools/inputmethods/ibus-engines/ibus-table-chinese {
