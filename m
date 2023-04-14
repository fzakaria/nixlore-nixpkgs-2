From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arianna: init at 1.0.0
Date: Fri, 14 Apr 2023 03:39:04 +0000
Message-ID: <226105.patch.05aecb72098d@nixpkgs.nixlore.dev>
In-Reply-To: <226105@nixpkgs.nixlore.dev>
References: <226105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226105/commits/05aecb72098db7157bb2d7eeef9bf16f526b8191
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/arianna/default.nix | 70 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/applications/office/arianna/default.nix

diff --git a/pkgs/applications/office/arianna/default.nix b/pkgs/applications/office/arianna/default.nix
new file mode 100644
index 000000000000..e11ccfa4bbcc
--- /dev/null
+++ b/pkgs/applications/office/arianna/default.nix
@@ -0,0 +1,70 @@
+{ lib
+, mkDerivation
+, fetchurl
+
+, cmake
+, extra-cmake-modules
+, reuse
+, wrapGAppsHook
+
+, baloo
+, karchive
+, kconfig
+, kcoreaddons
+, kdbusaddons
+, kfilemetadata
+, ki18n
+, kirigami2
+, kirigami-addons
+, kquickcharts
+, kwindowsystem
+, qqc2-desktop-style
+, qtbase
+, qtquickcontrols2
+, qtwebengine
+, qtwebsockets
+}:
+
+mkDerivation rec {
+  pname = "arianna";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/arianna/arianna-${version}.tar.xz";
+    hash = "sha256-UZnetRo0ozBMCOoIz56qExv92uZ8dyaW5cgI835vARs=";
+  };
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    cmake
+    reuse
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    baloo
+    kconfig
+    kcoreaddons
+    kdbusaddons
+    kfilemetadata
+    ki18n
+    kirigami2
+    kirigami-addons
+    kquickcharts
+    kwindowsystem
+    qqc2-desktop-style
+    qtbase
+    qtquickcontrols2
+    qtwebengine
+    qtwebsockets
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "EPub Reader for mobile devices";
+    homepage = "https://invent.kde.org/graphics/arianna";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ apfelkuchen6 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5e784b19c14..2793830b9bd3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28854,6 +28854,8 @@ with pkgs;
 
   argo-rollouts = callPackage ../applications/networking/cluster/argo-rollouts { };
 
+  arianna = libsForQt5.callPackage ../applications/office/arianna { };
+
   ario = callPackage ../applications/audio/ario { };
 
   arion = callPackage ../applications/virtualization/arion { };
