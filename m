From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cubocore.packages: added
Date: Wed, 28 Jul 2021 13:35:09 +0000
Message-ID: <131820.patch.c44dbcee7388@nixpkgs.nixlore.dev>
In-Reply-To: <131820@nixpkgs.nixlore.dev>
References: <131820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131820/commits/c44dbcee738898a3cf6a4dc95366463cc5771ddf
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/coreimage/default.nix            | 31 ----------
 pkgs/applications/misc/coreaction/default.nix | 41 ------------
 pkgs/applications/misc/corefm/default.nix     | 32 ----------
 pkgs/applications/misc/coregarage/default.nix | 33 ----------
 pkgs/applications/misc/corehunt/default.nix   | 31 ----------
 .../coretoppings/0001-fix-install-phase.patch |  8 ---
 .../misc/coretoppings/default.nix             | 62 -------------------
 .../coreterminal/default.nix                  | 42 -------------
 pkgs/misc/cubocore/coreaction/default.nix     | 41 ++++++++++++
 pkgs/misc/cubocore/corearchiver/default.nix   | 33 ++++++++++
 pkgs/misc/cubocore/corefm/default.nix         | 32 ++++++++++
 pkgs/misc/cubocore/coregarage/default.nix     | 33 ++++++++++
 pkgs/misc/cubocore/corehunt/default.nix       | 31 ++++++++++
 pkgs/misc/cubocore/coreimage/default.nix      | 31 ++++++++++
 pkgs/misc/cubocore/coreinfo/default.nix       | 34 ++++++++++
 pkgs/misc/cubocore/corekeyboard/default.nix   | 34 ++++++++++
 pkgs/misc/cubocore/corepad/default.nix        | 31 ++++++++++
 pkgs/misc/cubocore/corepaint/default.nix      | 31 ++++++++++
 pkgs/misc/cubocore/corepdf/default.nix        | 32 ++++++++++
 pkgs/misc/cubocore/corepins/default.nix       | 31 ++++++++++
 pkgs/misc/cubocore/corerenamer/default.nix    | 31 ++++++++++
 pkgs/misc/cubocore/coreshot/default.nix       | 32 ++++++++++
 pkgs/misc/cubocore/corestats/default.nix      | 33 ++++++++++
 pkgs/misc/cubocore/corestuff/default.nix      | 35 +++++++++++
 pkgs/misc/cubocore/coreterminal/default.nix   | 42 +++++++++++++
 pkgs/misc/cubocore/coretime/default.nix       | 32 ++++++++++
 .../coretoppings/0001-fix-install-phase.patch |  8 +++
 pkgs/misc/cubocore/coretoppings/default.nix   | 62 +++++++++++++++++++
 pkgs/misc/cubocore/coreuniverse/default.nix   | 31 ++++++++++
 pkgs/misc/cubocore/libcprime/default.nix      | 40 ++++++++++++
 pkgs/misc/cubocore/libcsys/default.nix        | 31 ++++++++++
 pkgs/tools/archivers/corearchiver/default.nix | 33 ----------
 pkgs/tools/misc/coreshot/default.nix          | 32 ----------
 pkgs/top-level/all-packages.nix               | 20 ------
 pkgs/top-level/cubocore-packages.nix          | 54 ++++++++++++++++
 35 files changed, 825 insertions(+), 365 deletions(-)
 delete mode 100644 pkgs/applications/graphics/coreimage/default.nix
 delete mode 100644 pkgs/applications/misc/coreaction/default.nix
 delete mode 100644 pkgs/applications/misc/corefm/default.nix
 delete mode 100644 pkgs/applications/misc/coregarage/default.nix
 delete mode 100644 pkgs/applications/misc/corehunt/default.nix
 delete mode 100644 pkgs/applications/misc/coretoppings/0001-fix-install-phase.patch
 delete mode 100644 pkgs/applications/misc/coretoppings/default.nix
 delete mode 100644 pkgs/applications/terminal-emulators/coreterminal/default.nix
 create mode 100644 pkgs/misc/cubocore/coreaction/default.nix
 create mode 100644 pkgs/misc/cubocore/corearchiver/default.nix
 create mode 100644 pkgs/misc/cubocore/corefm/default.nix
 create mode 100644 pkgs/misc/cubocore/coregarage/default.nix
 create mode 100644 pkgs/misc/cubocore/corehunt/default.nix
 create mode 100644 pkgs/misc/cubocore/coreimage/default.nix
 create mode 100644 pkgs/misc/cubocore/coreinfo/default.nix
 create mode 100644 pkgs/misc/cubocore/corekeyboard/default.nix
 create mode 100644 pkgs/misc/cubocore/corepad/default.nix
 create mode 100644 pkgs/misc/cubocore/corepaint/default.nix
 create mode 100644 pkgs/misc/cubocore/corepdf/default.nix
 create mode 100644 pkgs/misc/cubocore/corepins/default.nix
 create mode 100644 pkgs/misc/cubocore/corerenamer/default.nix
 create mode 100644 pkgs/misc/cubocore/coreshot/default.nix
 create mode 100644 pkgs/misc/cubocore/corestats/default.nix
 create mode 100644 pkgs/misc/cubocore/corestuff/default.nix
 create mode 100644 pkgs/misc/cubocore/coreterminal/default.nix
 create mode 100644 pkgs/misc/cubocore/coretime/default.nix
 create mode 100644 pkgs/misc/cubocore/coretoppings/0001-fix-install-phase.patch
 create mode 100644 pkgs/misc/cubocore/coretoppings/default.nix
 create mode 100644 pkgs/misc/cubocore/coreuniverse/default.nix
 create mode 100644 pkgs/misc/cubocore/libcprime/default.nix
 create mode 100644 pkgs/misc/cubocore/libcsys/default.nix
 delete mode 100644 pkgs/tools/archivers/corearchiver/default.nix
 delete mode 100644 pkgs/tools/misc/coreshot/default.nix
 create mode 100644 pkgs/top-level/cubocore-packages.nix

diff --git a/pkgs/applications/graphics/coreimage/default.nix b/pkgs/applications/graphics/coreimage/default.nix
deleted file mode 100644
index 1dcff1f6e8f2..000000000000
--- a/pkgs/applications/graphics/coreimage/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ mkDerivation, lib, fetchFromGitLab, libcprime, qtbase, cmake, ninja }:
-
-mkDerivation rec {
-  pname = "coreimage";
-  version = "4.2.0";
-
-  src = fetchFromGitLab {
-    owner = "cubocore/coreapps";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-dxRHzSG5ea1MhpTjgZbFztV9mElEaeOK4NsmieSgf5Q";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  buildInputs = [
-    qtbase
-    libcprime
-  ];
-
-  meta = with lib; {
-    description = "An image viewer from the C Suite";
-    homepage = "https://gitlab.com/cubocore/coreapps/coreimage";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/misc/coreaction/default.nix b/pkgs/applications/misc/coreaction/default.nix
deleted file mode 100644
index be9d02bf3393..000000000000
--- a/pkgs/applications/misc/coreaction/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ mkDerivation, lib, fetchFromGitLab, fetchpatch, qtsvg, qtbase, libcsys, libcprime, cmake, ninja, }:
-
-mkDerivation rec {
-  pname = "coreaction";
-  version = "4.2.0";
-
-  src = fetchFromGitLab {
-    owner = "cubocore/coreapps";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-5qEZNLvbgLoAOXij0wXoVw2iyvytsYZikSJDm6F6ddc=";
-  };
-
-  patches = [
-    ## Fix Plugin Error: "The shared library was not found." "libbatery.so"
-    (fetchpatch {
-      url = "https://gitlab.com/cubocore/coreapps/coreaction/-/commit/1d1307363614a117978723eaad2332e6e8c05b28.patch";
-      sha256 = "039x19rsm23l9vxd5mnbl6gvc3is0igahf47kv54v6apz2q72l3f";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  buildInputs = [
-    qtsvg
-    qtbase
-    libcsys
-    libcprime
-  ];
-
-  meta = with lib; {
-    description = "A side bar for showing widgets from the C Suite";
-    homepage = "https://gitlab.com/cubocore/coreapps/coreaction";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/misc/corefm/default.nix b/pkgs/applications/misc/corefm/default.nix
deleted file mode 100644
index 9ad99e3aa06b..000000000000
--- a/pkgs/applications/misc/corefm/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ mkDerivation, lib, fetchFromGitLab, qtbase, libcprime, libcsys, cmake, ninja }:
-
-mkDerivation rec {
-  pname = "corefm";
-  version = "4.2.0";
-
-  src = fetchFromGitLab {
-    owner = "cubocore/coreapps";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-PczKIKY9uCD+cAzAC6Gkb+g+cn9KKCQYd3epoZK8bvA=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  buildInputs = [
-    qtbase
-    libcprime
-    libcsys
-  ];
-
-  meta = with lib; {
-    description = "A lightwight filemanager from the C Suite";
-    homepage = "https://gitlab.com/cubocore/coreapps/corefm";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/misc/coregarage/default.nix b/pkgs/applications/misc/coregarage/default.nix
deleted file mode 100644
index 6d665479764a..000000000000
--- a/pkgs/applications/misc/coregarage/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ mkDerivation, lib, fetchFromGitLab, qtbase, libarchive, libarchive-qt, libcprime, cmake, ninja }:
-
-mkDerivation rec {
-  pname = "coregarage";
-  version = "4.2.0";
-
-  src = fetchFromGitLab {
-    owner = "cubocore/coreapps";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-2pOQwSj+QKwpHVJp7VCyq6QpVW5wLUf/BE7ReXrJ78s=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  buildInputs = [
-    qtbase
-    libcprime
-    libarchive
-    libarchive-qt
-  ];
-
-  meta = with lib; {
-    description = "A settings manager for the C Suite";
-    homepage = "https://gitlab.com/cubocore/coreapps/coregarage";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/misc/corehunt/default.nix b/pkgs/applications/misc/corehunt/default.nix
deleted file mode 100644
index ad1fabb25043..000000000000
--- a/pkgs/applications/misc/corehunt/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ mkDerivation, lib, fetchFromGitLab, qtbase, libcprime, cmake, ninja }:
-
-mkDerivation rec {
-  pname = "corehunt";
-  version = "4.2.0";
-
-  src = fetchFromGitLab {
-    owner = "cubocore/coreapps";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-KnIqLI8MtLirFycW2YNHAjS7EDfU3dpqb6vVq9Tl6Ow=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  buildInputs = [
-    qtbase
-    libcprime
-  ];
-
-  meta = with lib; {
-    description = "A file finder utility from the C Suite";
-    homepage = "https://gitlab.com/cubocore/coreapps/corehunt";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/misc/coretoppings/0001-fix-install-phase.patch b/pkgs/applications/misc/coretoppings/0001-fix-install-phase.patch
deleted file mode 100644
index 8a8b0ae40109..000000000000
--- a/pkgs/applications/misc/coretoppings/0001-fix-install-phase.patch
+++ /dev/null
@@ -1,8 +0,0 @@
---- a/corepkit/CMakeLists.txt
-+++ b/corepkit/Cmakelists.txt
-@@ -32,4 +32,4 @@
- target_link_libraries( corepkit  Qt5::Core )
- 
- install( TARGETS corepkit DESTINATION libexec/coreapps/ )
--install( FILES org.cubocore.coreapps.policy DESTINATION /usr/share/polkit-1/actions/ )
-+install( FILES org.cubocore.coreapps.policy DESTINATION ${CMAKE_INSTALL_PREFIX}/usr/share/polkit-1/actions/ )
diff --git a/pkgs/applications/misc/coretoppings/default.nix b/pkgs/applications/misc/coretoppings/default.nix
deleted file mode 100644
index eff253ffcc2e..000000000000
--- a/pkgs/applications/misc/coretoppings/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ mkDerivation, lib, fetchFromGitLab, libcprime, cmake, ninja
-, ffmpeg, qtbase, qtx11extras, qtconnectivity, v4l-utils, grim, wf-recorder
-, libdbusmenu, playerctl, xorg, iio-sensor-proxy, inotify-tools
-, bluez, networkmanager, connman, redshift, gawk
-, polkit, libnotify, systemd, xdg-utils }:
-
-mkDerivation rec {
-  pname = "coretoppings";
-  version = "4.2.0";
-
-  src = fetchFromGitLab {
-    owner = "cubocore/coreapps";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-DpmzGqjW1swLirRLzd5nblAb40LHAmf8nL+VykQNL3E=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  patches = [
-    # Fix file cannot create directory: /var/empty/share/polkit-1/actions
-    ./0001-fix-install-phase.patch
-  ];
-
-  buildInputs = [
-    qtbase
-    qtx11extras
-    qtconnectivity
-    libdbusmenu
-    libcprime
-    ffmpeg
-    v4l-utils
-    grim
-    wf-recorder
-    playerctl
-    xorg.xrandr
-    xorg.xinput
-    xorg.libXdamage
-    iio-sensor-proxy
-    inotify-tools
-    bluez
-    networkmanager
-    connman
-    redshift
-    gawk
-    polkit
-    libnotify
-    systemd
-    xdg-utils
-  ];
-
-  meta = with lib; {
-    description = "Additional features,plugins etc for CuboCore Application Suite";
-    homepage = "https://gitlab.com/cubocore/coreapps/coretoppings";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/terminal-emulators/coreterminal/default.nix b/pkgs/applications/terminal-emulators/coreterminal/default.nix
deleted file mode 100644
index e358fae0716f..000000000000
--- a/pkgs/applications/terminal-emulators/coreterminal/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ mkDerivation
-, lib
-, fetchFromGitLab
-, cmake
-, ninja
-, qtbase
-, qtserialport
-, qtermwidget
-, libcprime
-}:
-
-mkDerivation rec {
-  pname = "coreterminal";
-  version = "4.2.0";
-
-  src = fetchFromGitLab {
-    owner = "cubocore/coreapps";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-YXs6VTem3AaK4n1DYwKP/jqNuf09Srn2THHyJJnArlc=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  buildInputs = [
-    qtbase
-    qtserialport
-    qtermwidget
-    libcprime
-  ];
-
-  meta = with lib; {
-    description = "A terminal emulator from the C Suite";
-    homepage = "https://gitlab.com/cubocore/coreapps/coreterminal";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/misc/cubocore/coreaction/default.nix b/pkgs/misc/cubocore/coreaction/default.nix
new file mode 100644
index 000000000000..be9d02bf3393
--- /dev/null
+++ b/pkgs/misc/cubocore/coreaction/default.nix
@@ -0,0 +1,41 @@
+{ mkDerivation, lib, fetchFromGitLab, fetchpatch, qtsvg, qtbase, libcsys, libcprime, cmake, ninja, }:
+
+mkDerivation rec {
+  pname = "coreaction";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-5qEZNLvbgLoAOXij0wXoVw2iyvytsYZikSJDm6F6ddc=";
+  };
+
+  patches = [
+    ## Fix Plugin Error: "The shared library was not found." "libbatery.so"
+    (fetchpatch {
+      url = "https://gitlab.com/cubocore/coreapps/coreaction/-/commit/1d1307363614a117978723eaad2332e6e8c05b28.patch";
+      sha256 = "039x19rsm23l9vxd5mnbl6gvc3is0igahf47kv54v6apz2q72l3f";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtsvg
+    qtbase
+    libcsys
+    libcprime
+  ];
+
+  meta = with lib; {
+    description = "A side bar for showing widgets from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/coreaction";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/corearchiver/default.nix b/pkgs/misc/cubocore/corearchiver/default.nix
new file mode 100644
index 000000000000..217520dde994
--- /dev/null
+++ b/pkgs/misc/cubocore/corearchiver/default.nix
@@ -0,0 +1,33 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, libarchive, libarchive-qt, libcprime, cmake, ninja, }:
+
+mkDerivation rec {
+  pname = "corearchiver";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-FJGsQp1lbsrvlzKPiTv/FC9RH2+JRwwIvkLDTFW8t5s=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    libcprime
+    libarchive-qt
+    libarchive
+  ];
+
+  meta = with lib; {
+    description = "Archiver from the C Suite to create and extract archives";
+    homepage = "https://gitlab.com/cubocore/coreapps/corearchiver";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/corefm/default.nix b/pkgs/misc/cubocore/corefm/default.nix
new file mode 100644
index 000000000000..9ad99e3aa06b
--- /dev/null
+++ b/pkgs/misc/cubocore/corefm/default.nix
@@ -0,0 +1,32 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, libcprime, libcsys, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "corefm";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-PczKIKY9uCD+cAzAC6Gkb+g+cn9KKCQYd3epoZK8bvA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    libcprime
+    libcsys
+  ];
+
+  meta = with lib; {
+    description = "A lightwight filemanager from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/corefm";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/coregarage/default.nix b/pkgs/misc/cubocore/coregarage/default.nix
new file mode 100644
index 000000000000..6d665479764a
--- /dev/null
+++ b/pkgs/misc/cubocore/coregarage/default.nix
@@ -0,0 +1,33 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, libarchive, libarchive-qt, libcprime, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "coregarage";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-2pOQwSj+QKwpHVJp7VCyq6QpVW5wLUf/BE7ReXrJ78s=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    libcprime
+    libarchive
+    libarchive-qt
+  ];
+
+  meta = with lib; {
+    description = "A settings manager for the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/coregarage";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/corehunt/default.nix b/pkgs/misc/cubocore/corehunt/default.nix
new file mode 100644
index 000000000000..ad1fabb25043
--- /dev/null
+++ b/pkgs/misc/cubocore/corehunt/default.nix
@@ -0,0 +1,31 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, libcprime, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "corehunt";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-KnIqLI8MtLirFycW2YNHAjS7EDfU3dpqb6vVq9Tl6Ow=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    libcprime
+  ];
+
+  meta = with lib; {
+    description = "A file finder utility from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/corehunt";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/coreimage/default.nix b/pkgs/misc/cubocore/coreimage/default.nix
new file mode 100644
index 000000000000..1dcff1f6e8f2
--- /dev/null
+++ b/pkgs/misc/cubocore/coreimage/default.nix
@@ -0,0 +1,31 @@
+{ mkDerivation, lib, fetchFromGitLab, libcprime, qtbase, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "coreimage";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-dxRHzSG5ea1MhpTjgZbFztV9mElEaeOK4NsmieSgf5Q";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    libcprime
+  ];
+
+  meta = with lib; {
+    description = "An image viewer from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/coreimage";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/coreinfo/default.nix b/pkgs/misc/cubocore/coreinfo/default.nix
new file mode 100644
index 000000000000..d1f1f8b2fb30
--- /dev/null
+++ b/pkgs/misc/cubocore/coreinfo/default.nix
@@ -0,0 +1,34 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, libcprime, libzen, libmediainfo, zlib, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "coreinfo";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-kLBOvvulHE1+4TyZVEVZwEA+Id7+w8fI3ll+QL2ukr0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    libcprime
+    libzen
+    libmediainfo
+    zlib
+  ];
+
+  meta = with lib; {
+    description = "A file information tool from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/coreinfo";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/corekeyboard/default.nix b/pkgs/misc/cubocore/corekeyboard/default.nix
new file mode 100644
index 000000000000..e88969ec2b14
--- /dev/null
+++ b/pkgs/misc/cubocore/corekeyboard/default.nix
@@ -0,0 +1,34 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, qtx11extras, libcprime, xorg, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "corekeyboard";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-0CbQ43BN4ORvtxs6FwNkgk/0jcVdFJq/tqvjUGYanM4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    qtx11extras
+    xorg.libXtst
+    xorg.libX11
+    libcprime
+  ];
+
+  meta = with lib; {
+    description = "A virtual keyboard for X11 from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/corekeyboard";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/corepad/default.nix b/pkgs/misc/cubocore/corepad/default.nix
new file mode 100644
index 000000000000..76ae26d7dd3c
--- /dev/null
+++ b/pkgs/misc/cubocore/corepad/default.nix
@@ -0,0 +1,31 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, libcprime, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "corepad";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-2bGHVv0+0NlkIqnvWm014Kr20uARWnOS5xSuNmCt/bQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    libcprime
+  ];
+
+  meta = with lib; {
+    description = "A document editor from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/corepad";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/corepaint/default.nix b/pkgs/misc/cubocore/corepaint/default.nix
new file mode 100644
index 000000000000..5c709cff5e90
--- /dev/null
+++ b/pkgs/misc/cubocore/corepaint/default.nix
@@ -0,0 +1,31 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, libcprime, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "corepaint";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-nATraYm7FZEXoNWgXt1G86KdrAvRgM358F+YdfWcnkg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    libcprime
+  ];
+
+  meta = with lib; {
+    description = "A paint app from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/corepaint";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/corepdf/default.nix b/pkgs/misc/cubocore/corepdf/default.nix
new file mode 100644
index 000000000000..5415c52a11a1
--- /dev/null
+++ b/pkgs/misc/cubocore/corepdf/default.nix
@@ -0,0 +1,32 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, poppler, libcprime, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "corepdf";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-HeOklgCwJ5h3DeelJOZqasG+eC9DGG3R0Cqg2yPKYhM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    poppler
+    libcprime
+  ];
+
+  meta = with lib; {
+    description = "A PDF viewer from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/corepdf";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/corepins/default.nix b/pkgs/misc/cubocore/corepins/default.nix
new file mode 100644
index 000000000000..24692e7ce7ef
--- /dev/null
+++ b/pkgs/misc/cubocore/corepins/default.nix
@@ -0,0 +1,31 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, libcprime, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "corepins";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-H/l/MHHrTmkfznVKUHFAhim8b/arT5SNK5fxTvjsTE4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    libcprime
+  ];
+
+  meta = with lib; {
+    description = "A bookmarking app from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/corepins";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/corerenamer/default.nix b/pkgs/misc/cubocore/corerenamer/default.nix
new file mode 100644
index 000000000000..6ca02bd8502d
--- /dev/null
+++ b/pkgs/misc/cubocore/corerenamer/default.nix
@@ -0,0 +1,31 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, libcprime, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "corerenamer";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-OI7M7vV0CA42J5cWCqgGKEzUUHSgIJCWRTXmKRD6Jb0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    libcprime
+  ];
+
+  meta = with lib; {
+    description = "A batch file renamer from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/corerenamer";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/coreshot/default.nix b/pkgs/misc/cubocore/coreshot/default.nix
new file mode 100644
index 000000000000..bb2404b1ed52
--- /dev/null
+++ b/pkgs/misc/cubocore/coreshot/default.nix
@@ -0,0 +1,32 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, qtx11extras, libcprime, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "coreshot";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-HKgGeuM3CKGXwnFwSw6a0AB0klZKY5YS9C4q2UT6TN8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    qtx11extras
+    libcprime
+  ];
+
+  meta = with lib; {
+    description = "A screen capture utility from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/coreshot";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/corestats/default.nix b/pkgs/misc/cubocore/corestats/default.nix
new file mode 100644
index 000000000000..dc4f6f8f91bb
--- /dev/null
+++ b/pkgs/misc/cubocore/corestats/default.nix
@@ -0,0 +1,33 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, libcprime, libcsys, lm_sensors, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "corestats";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-/WBetvbd8e4v+j6e2xbGtSLwNMdLlaahSIks6r889B4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    libcprime
+    libcsys
+    lm_sensors
+  ];
+
+  meta = with lib; {
+    description = "A system resource viewer from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/corestats";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/corestuff/default.nix b/pkgs/misc/cubocore/corestuff/default.nix
new file mode 100644
index 000000000000..576ba14f9ad4
--- /dev/null
+++ b/pkgs/misc/cubocore/corestuff/default.nix
@@ -0,0 +1,35 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, qtx11extras, kglobalaccel, libcprime, libcsys, xorg, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "corestuff";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-/mmCIHZXn/Jpjr37neI6owWuU1VO6o7wmRj6ZH8tUbo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    qtx11extras
+    kglobalaccel
+    libcprime
+    libcsys
+    xorg.libXcomposite
+  ];
+
+  meta = with lib; {
+    description = "An activity viewer from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/corestuff";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/coreterminal/default.nix b/pkgs/misc/cubocore/coreterminal/default.nix
new file mode 100644
index 000000000000..e358fae0716f
--- /dev/null
+++ b/pkgs/misc/cubocore/coreterminal/default.nix
@@ -0,0 +1,42 @@
+{ mkDerivation
+, lib
+, fetchFromGitLab
+, cmake
+, ninja
+, qtbase
+, qtserialport
+, qtermwidget
+, libcprime
+}:
+
+mkDerivation rec {
+  pname = "coreterminal";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-YXs6VTem3AaK4n1DYwKP/jqNuf09Srn2THHyJJnArlc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    qtserialport
+    qtermwidget
+    libcprime
+  ];
+
+  meta = with lib; {
+    description = "A terminal emulator from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/coreterminal";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/coretime/default.nix b/pkgs/misc/cubocore/coretime/default.nix
new file mode 100644
index 000000000000..9f49fc16148c
--- /dev/null
+++ b/pkgs/misc/cubocore/coretime/default.nix
@@ -0,0 +1,32 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, qtmultimedia, libcprime, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "coretime";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-b7oqHhsuHsy96IAXPUtw+WqneEHgn/nUDgHiJt2aXXM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    qtmultimedia
+    libcprime
+  ];
+
+  meta = with lib; {
+    description = "A time related task manager from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/coretime";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/coretoppings/0001-fix-install-phase.patch b/pkgs/misc/cubocore/coretoppings/0001-fix-install-phase.patch
new file mode 100644
index 000000000000..8a8b0ae40109
--- /dev/null
+++ b/pkgs/misc/cubocore/coretoppings/0001-fix-install-phase.patch
@@ -0,0 +1,8 @@
+--- a/corepkit/CMakeLists.txt
++++ b/corepkit/Cmakelists.txt
+@@ -32,4 +32,4 @@
+ target_link_libraries( corepkit  Qt5::Core )
+ 
+ install( TARGETS corepkit DESTINATION libexec/coreapps/ )
+-install( FILES org.cubocore.coreapps.policy DESTINATION /usr/share/polkit-1/actions/ )
++install( FILES org.cubocore.coreapps.policy DESTINATION ${CMAKE_INSTALL_PREFIX}/usr/share/polkit-1/actions/ )
diff --git a/pkgs/misc/cubocore/coretoppings/default.nix b/pkgs/misc/cubocore/coretoppings/default.nix
new file mode 100644
index 000000000000..eff253ffcc2e
--- /dev/null
+++ b/pkgs/misc/cubocore/coretoppings/default.nix
@@ -0,0 +1,62 @@
+{ mkDerivation, lib, fetchFromGitLab, libcprime, cmake, ninja
+, ffmpeg, qtbase, qtx11extras, qtconnectivity, v4l-utils, grim, wf-recorder
+, libdbusmenu, playerctl, xorg, iio-sensor-proxy, inotify-tools
+, bluez, networkmanager, connman, redshift, gawk
+, polkit, libnotify, systemd, xdg-utils }:
+
+mkDerivation rec {
+  pname = "coretoppings";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-DpmzGqjW1swLirRLzd5nblAb40LHAmf8nL+VykQNL3E=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  patches = [
+    # Fix file cannot create directory: /var/empty/share/polkit-1/actions
+    ./0001-fix-install-phase.patch
+  ];
+
+  buildInputs = [
+    qtbase
+    qtx11extras
+    qtconnectivity
+    libdbusmenu
+    libcprime
+    ffmpeg
+    v4l-utils
+    grim
+    wf-recorder
+    playerctl
+    xorg.xrandr
+    xorg.xinput
+    xorg.libXdamage
+    iio-sensor-proxy
+    inotify-tools
+    bluez
+    networkmanager
+    connman
+    redshift
+    gawk
+    polkit
+    libnotify
+    systemd
+    xdg-utils
+  ];
+
+  meta = with lib; {
+    description = "Additional features,plugins etc for CuboCore Application Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/coretoppings";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/coreuniverse/default.nix b/pkgs/misc/cubocore/coreuniverse/default.nix
new file mode 100644
index 000000000000..0a86b70ba21e
--- /dev/null
+++ b/pkgs/misc/cubocore/coreuniverse/default.nix
@@ -0,0 +1,31 @@
+{ mkDerivation, lib, fetchFromGitLab, qtbase, libcprime, cmake, ninja }:
+
+mkDerivation rec {
+  pname = "coreuniverse";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore/coreapps";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-YZCMyYMAvd/xQYNUnURIvmQwaM+X+Ql93OS4ZIyAZLY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    libcprime
+  ];
+
+  meta = with lib; {
+    description = "Shows information about apps from the C Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/coreuniverse";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/libcprime/default.nix b/pkgs/misc/cubocore/libcprime/default.nix
new file mode 100644
index 000000000000..4db6ac1b46b8
--- /dev/null
+++ b/pkgs/misc/cubocore/libcprime/default.nix
@@ -0,0 +1,40 @@
+{ mkDerivation
+, lib
+, fetchFromGitLab
+, libnotify
+, cmake
+, ninja
+, qtbase
+, qtconnectivity
+}:
+
+mkDerivation rec {
+  pname = "libcprime";
+  version = "4.2.2";
+
+  src = fetchFromGitLab {
+    owner = "cubocore";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-RywvFATA/+fDP/TR5QRWaJlDgy3EID//iVmrJcj3GXI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    qtconnectivity
+    libnotify
+  ];
+
+  meta = with lib; {
+    description = "A library for bookmarking, saving recent activites, managing settings of C-Suite";
+    homepage = "https://gitlab.com/cubocore/coreapps/libcprime";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/misc/cubocore/libcsys/default.nix b/pkgs/misc/cubocore/libcsys/default.nix
new file mode 100644
index 000000000000..cec6e501bb5b
--- /dev/null
+++ b/pkgs/misc/cubocore/libcsys/default.nix
@@ -0,0 +1,31 @@
+{ mkDerivation, lib, fetchFromGitLab, udisks2, qtbase, cmake, ninja, }:
+
+mkDerivation rec {
+  pname = "libcsys";
+  version = "4.2.0";
+
+  src = fetchFromGitLab {
+    owner = "cubocore";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-9LH95uJJIn4FHfnikGi5UCI6nUNW+1cSZnJ/KpZDI5Y=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    qtbase
+    udisks2
+  ];
+
+  meta = with lib; {
+    description = "Library for managing drive and getting system resource information in real time";
+    homepage = "https://gitlab.com/cubocore/libcsys";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dan4ik605743 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/archivers/corearchiver/default.nix b/pkgs/tools/archivers/corearchiver/default.nix
deleted file mode 100644
index 217520dde994..000000000000
--- a/pkgs/tools/archivers/corearchiver/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ mkDerivation, lib, fetchFromGitLab, qtbase, libarchive, libarchive-qt, libcprime, cmake, ninja, }:
-
-mkDerivation rec {
-  pname = "corearchiver";
-  version = "4.2.0";
-
-  src = fetchFromGitLab {
-    owner = "cubocore/coreapps";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-FJGsQp1lbsrvlzKPiTv/FC9RH2+JRwwIvkLDTFW8t5s=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  buildInputs = [
-    qtbase
-    libcprime
-    libarchive-qt
-    libarchive
-  ];
-
-  meta = with lib; {
-    description = "Archiver from the C Suite to create and extract archives";
-    homepage = "https://gitlab.com/cubocore/coreapps/corearchiver";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/tools/misc/coreshot/default.nix b/pkgs/tools/misc/coreshot/default.nix
deleted file mode 100644
index bb2404b1ed52..000000000000
--- a/pkgs/tools/misc/coreshot/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ mkDerivation, lib, fetchFromGitLab, qtbase, qtx11extras, libcprime, cmake, ninja }:
-
-mkDerivation rec {
-  pname = "coreshot";
-  version = "4.2.0";
-
-  src = fetchFromGitLab {
-    owner = "cubocore/coreapps";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-HKgGeuM3CKGXwnFwSw6a0AB0klZKY5YS9C4q2UT6TN8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  buildInputs = [
-    qtbase
-    qtx11extras
-    libcprime
-  ];
-
-  meta = with lib; {
-    description = "A screen capture utility from the C Suite";
-    homepage = "https://gitlab.com/cubocore/coreapps/coreshot";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22529d60400b..7c10d84208a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -933,10 +933,6 @@ in
 
   cool-retro-term = libsForQt5.callPackage ../applications/terminal-emulators/cool-retro-term { };
 
-  coreterminal = libsForQt5.callPackage ../applications/terminal-emulators/coreterminal {
-    inherit (lxqt) qtermwidget;
-  };
-
   eterm = callPackage ../applications/terminal-emulators/eterm { };
 
   evilvte = callPackage ../applications/terminal-emulators/evilvte (config.evilvte or {});
@@ -1409,8 +1405,6 @@ in
 
   codeql = callPackage ../development/tools/analysis/codeql { };
 
-  corearchiver = libsForQt5.callPackage ../tools/archivers/corearchiver { };
-
   container-linux-config-transpiler = callPackage ../development/tools/container-linux-config-transpiler { };
 
   fedora-backgrounds = callPackage ../data/misc/fedora-backgrounds { };
@@ -3908,16 +3902,8 @@ in
                                                                         qtbase = qt5.qtbase;
                                                                       };
 
-  coregarage = libsForQt5.callPackage ../applications/misc/coregarage { };
-
-  coreshot = libsForQt5.callPackage ../tools/misc/coreshot { };
-
   c14 = callPackage ../applications/networking/c14 { };
 
-  corehunt = libsForQt5.callPackage ../applications/misc/corehunt { };
-
-  coretoppings = libsForQt5.callPackage ../applications/misc/coretoppings { };
-
   certstrap = callPackage ../tools/security/certstrap { };
 
   cfssl = callPackage ../tools/security/cfssl { };
@@ -23191,8 +23177,6 @@ in
 
   cheesecutter = callPackage ../applications/audio/cheesecutter { };
 
-  corefm = libsForQt5.callPackage ../applications/misc/corefm { };
-
   milkytracker = callPackage ../applications/audio/milkytracker { };
 
   ptcollab = libsForQt5.callPackage ../applications/audio/ptcollab { };
@@ -23529,8 +23513,6 @@ in
 
   copyq = libsForQt5.callPackage ../applications/misc/copyq { };
 
-  coreaction = libsForQt5.callPackage ../applications/misc/coreaction { };
-
   corectrl = libsForQt5.callPackage ../applications/misc/corectrl { };
 
   coriander = callPackage ../applications/video/coriander {
@@ -23539,8 +23521,6 @@ in
 
   corrscope = libsForQt5.callPackage ../applications/video/corrscope { };
 
-  coreimage = libsForQt5.callPackage ../applications/graphics/coreimage { };
-
   csa = callPackage ../applications/audio/csa { };
 
   csound = callPackage ../applications/audio/csound {
diff --git a/pkgs/top-level/cubocore-packages.nix b/pkgs/top-level/cubocore-packages.nix
new file mode 100644
index 000000000000..9cdf68aff4ff
--- /dev/null
+++ b/pkgs/top-level/cubocore-packages.nix
@@ -0,0 +1,54 @@
+{ makeScope, libsForQt5, lxqt }:
+
+let
+  packages = self: with self; {
+
+    # Libs
+    libcprime = callPackage ../misc/cubocore/libcprime {};
+
+    libcsys = callPackage ../misc/cubocore/libcsys {};
+
+    # Apps
+    coreaction = callPackage ../misc/cubocore/coreaction {};
+
+    corearchiver = callPackage ../misc/cubocore/corearchiver {};
+
+    corefm = callPackage ../misc/cubocore/corefm {};
+
+    coregarage = callPackage ../misc/cubocore/coregarage {};
+
+    corehunt = callPackage ../misc/cubocore/corehunt {};
+
+    coreimage = callPackage ../misc/cubocore/coreimage {};
+
+    coreinfo = callPackage ../misc/cubocore/coreinfo {};
+
+    corekeyboard = callPackage ../misc/cubocore/corekeyboard {};
+
+    corepad = callPackage ../misc/cubocore/corepad {};
+
+    corepaint = callPackage ../misc/cubocore/corepaint {};
+
+    corepdf = callPackage ../misc/cubocore/corepdf {};
+
+    corepins = callPackage ../misc/cubocore/corepins {};
+
+    corerenamer = callPackage ../misc/cubocore/corerenamer {};
+
+    coreshot = callPackage ../misc/cubocore/coreshot {};
+
+    corestats = callPackage ../misc/cubocore/corestats {};
+
+    corestuff = callPackage ../misc/cubocore/corestuff {};
+
+    coreterminal = callPackage ../misc/cubocore/coreterminal {
+        inherit (lxqt) qtermwidget;
+    };
+
+    coretime = callPackage ../misc/cubocore/coretime {};
+
+    coretoppings = callPackage ../misc/cubocore/coretoppings {};
+
+    coreuniverse = callPackage ../misc/cubocore/coreuniverse {};
+  };
+in makeScope libsForQt5.newScope packages
