From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qrca: init at unstable-2023-07-08
Date: Sun, 09 Jul 2023 20:49:05 +0000
Message-ID: <242535.patch.1d885ce9f95e@nixpkgs.nixlore.dev>
In-Reply-To: <242535@nixpkgs.nixlore.dev>
References: <242535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242535/commits/1d885ce9f95edbc76a03d9ffa5df54907e0a3c16
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qrca/default.nix | 72 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/applications/misc/qrca/default.nix

diff --git a/pkgs/applications/misc/qrca/default.nix b/pkgs/applications/misc/qrca/default.nix
new file mode 100644
index 000000000000..b7ccb75628aa
--- /dev/null
+++ b/pkgs/applications/misc/qrca/default.nix
@@ -0,0 +1,72 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, cmake
+, qtquickcontrols2
+, wrapQtAppsHook
+, extra-cmake-modules
+, kirigami2
+, prison
+, networkmanager-qt
+, ki18n
+, kcontacts
+, knotifications
+, kpurpose
+, kio
+, kservice
+, unstableGitUpdater
+, gst_all_1
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qrca";
+  version = "unstable-2023-07-08";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "utilities";
+    repo = "qrca";
+    rev = "c1024e9c6de76b42d4359db8b0e9e9af2e95052b";
+    hash = "sha256-f6mliSJ+0Vmp2jTcIdytQ6IcSe0eEzuhjGS36QiqGFk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    wrapQtAppsHook
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    qtquickcontrols2
+    kirigami2
+    prison
+    ki18n
+    kcontacts
+    knotifications
+    kpurpose
+    kio
+    kservice
+    networkmanager-qt
+  ] ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+  ]);
+
+  preFixup = ''
+    # add gstreamer plugins path to the wrapper
+    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  '';
+
+  passthru.updateScript = unstableGitUpdater {};
+
+  meta = with lib; {
+    description = "QR code scanner for Plasma Mobile";
+    homepage = "https://invent.kde.org/utilities/qrca";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ squalus ];
+    platforms = platforms.linux;
+    sourceProvenance = with sourceTypes; [ fromSource ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f7e82707481..07803c7d52ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41303,4 +41303,6 @@ with pkgs;
   waylyrics = callPackage ../applications/audio/waylyrics { };
 
   gitrs = callPackage ../tools/misc/gitrs { };
+
+  qrca = libsForQt5.callPackage ../applications/misc/qrca { };
 }
