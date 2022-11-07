From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipboard-inspector: init at 1.0.0-beta-1
Date: Mon, 07 Nov 2022 16:40:45 +0000
Message-ID: <200047.patch.820c85214d87@nixpkgs.nixlore.dev>
In-Reply-To: <200047@nixpkgs.nixlore.dev>
References: <200047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200047/commits/820c85214d87fbcb69d908174356b2a624bae30b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/clipboard-inspector/default.nix      | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/applications/misc/clipboard-inspector/default.nix

diff --git a/pkgs/applications/misc/clipboard-inspector/default.nix b/pkgs/applications/misc/clipboard-inspector/default.nix
new file mode 100644
index 000000000000..1a5b69de0fb5
--- /dev/null
+++ b/pkgs/applications/misc/clipboard-inspector/default.nix
@@ -0,0 +1,52 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, extra-cmake-modules
+, wrapGAppsHook
+, qt5
+, libsForQt5
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ClipboardInspector";
+  version = "1.0.0-beta-1";
+
+  src = fetchFromGitHub {
+    owner = "Cuperino";
+    repo = "ClipboardInspector";
+    rev = "v${version}";
+    sha256 = "qzEpFZ1mW0m/zB4j0Fq/zqB1seh1IDwGOGcw3CU+z64=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    qt5.wrapQtAppsHook
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    qt5.qtbase
+    qt5.qtquickcontrols2
+    qt5.qtsvg
+    libsForQt5.kirigami2
+    libsForQt5.kdeFrameworks.kcoreaddons
+    libsForQt5.kdeFrameworks.ki18n
+    libsForQt5.kdeFrameworks.syntax-highlighting
+  ];
+
+  # Prevent double-wrapping, inject wrapper args manually instead.
+  dontWrapGApps = true;
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/Cuperino/ClipboardInspector";
+    description = "Native clipboard inspection app";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8114377a37c2..e80574451892 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31147,6 +31147,8 @@ with pkgs;
 
   clightd = callPackage ../applications/misc/clight/clightd.nix { };
 
+  clipboard-inspector = callPackage ../applications/misc/clipboard-inspector { };
+
   clipgrab = libsForQt5.callPackage ../applications/video/clipgrab { };
 
   clipcat = callPackage ../applications/misc/clipcat { };
