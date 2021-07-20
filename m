From: "Pacman99" <pachum99@myrdd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] evolution-etesync: init at 1.1.0
Date: Tue, 20 Jul 2021 01:30:03 +0000
Message-ID: <130686.patch.6883e890c641@nixpkgs.nixlore.dev>
In-Reply-To: <130686@nixpkgs.nixlore.dev>
References: <130686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130686/commits/6883e890c64115796a9e92c2ee00e312a4cfefbe
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../evolution/evolution-etesync/default.nix   | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/evolution/evolution-etesync/default.nix

diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution-etesync/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution-etesync/default.nix
new file mode 100644
index 000000000000..490e0a76e6b9
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/evolution/evolution-etesync/default.nix
@@ -0,0 +1,69 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, gnome
+, cmake
+, gettext
+, intltool
+, pkg-config
+, evolution-data-server
+, evolution
+, sqlite
+, gtk3
+, webkitgtk
+, libgdata
+, libmspack
+, libetebase
+, autoPatchelfHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "evolution-etesync";
+  version = "1.1.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "evolution-etesync";
+    rev = version;
+    sha256 = "sha256-J6yRjj2FINXyILb/d0L9MMm7cIYmYPiMB6YMMxzT/Tw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+    intltool
+    pkg-config
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    evolution-data-server
+    evolution
+    sqlite
+    libgdata
+    gtk3
+    webkitgtk
+    libmspack
+    libetebase
+  ];
+
+  cmakeFlags = [
+    # don't try to install into ${evolution}
+    "-DFORCE_INSTALL_PREFIX=ON"
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "evolution-etesync";
+    };
+  };
+
+  meta = with lib; {
+    description = "EteSync plugin for Evolution";
+    homepage = "https://gitlab.gnome.org/GNOME/evolution-etesync";
+    license = licenses.lgpl2Plus;
+    maintainers = with maintainers; [ pacman99 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd652c5a9253..102652fb335f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23850,6 +23850,7 @@ in
   inherit (gnome) evince;
   evolution-data-server = gnome.evolution-data-server;
   evolution-ews = callPackage ../applications/networking/mailreaders/evolution/evolution-ews { };
+  evolution-etesync = callPackage ../applications/networking/mailreaders/evolution/evolution-etesync { };
   evolution = callPackage ../applications/networking/mailreaders/evolution/evolution { };
   evolutionWithPlugins = callPackage ../applications/networking/mailreaders/evolution/evolution/wrapper.nix { plugins = [ evolution evolution-ews ]; };
 
