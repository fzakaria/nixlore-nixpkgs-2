From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gwe: rename to greenwithenvy, 0.15.4 -> 0.15.5
Date: Wed, 06 Apr 2022 17:30:02 +0000
Message-ID: <167562.patch.eaf4ef3acd24@nixpkgs.nixlore.dev>
In-Reply-To: <167562@nixpkgs.nixlore.dev>
References: <167562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167562/commits/eaf4ef3acd241c6cfa197a317eab2a0359d93b8c
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renamed to match upstream.
---
 pkgs/tools/misc/greenwithenvy/default.nix | 97 +++++++++++++++++++++++
 pkgs/tools/misc/gwe/default.nix           | 89 ---------------------
 pkgs/top-level/aliases.nix                |  1 +
 pkgs/top-level/all-packages.nix           |  8 +-
 4 files changed, 102 insertions(+), 93 deletions(-)
 create mode 100644 pkgs/tools/misc/greenwithenvy/default.nix
 delete mode 100644 pkgs/tools/misc/gwe/default.nix

diff --git a/pkgs/tools/misc/greenwithenvy/default.nix b/pkgs/tools/misc/greenwithenvy/default.nix
new file mode 100644
index 000000000000..bf0931a66b9d
--- /dev/null
+++ b/pkgs/tools/misc/greenwithenvy/default.nix
@@ -0,0 +1,97 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, testVersion
+, greenwithenvy
+, wrapGAppsHook
+, makeWrapper
+, pkg-config
+, meson
+, ninja
+, cmake
+, gobject-introspection
+, desktop-file-utils
+, python3
+, gtk3
+, libdazzle
+, libappindicator-gtk3
+, libnotify
+, nvidia_x11
+ }:
+
+let
+ pythonEnv = python3.withPackages (pypkgs: with pypkgs; [
+   injector
+   matplotlib
+   peewee
+   pynvml
+   pygobject3
+   xlib
+   pyxdg
+   requests
+   rx
+   gtk3
+ ]);
+in stdenv.mkDerivation rec {
+  pname = "greenwithenvy";
+  version = "0.15.5";
+
+  src = fetchFromGitLab {
+    owner = "leinardi";
+    repo = "gwe";
+    rev = version;
+    sha256 = "sha256-bey/G+muDZsMMU3lVdNS6E/BnAJr29zLPE0MMT4sh1c=";
+  };
+
+  prePatch = ''
+    patchShebangs scripts/{make_local_manifest,meson_post_install}.py
+
+    substituteInPlace gwe/repository/nvidia_repository.py \
+      --replace "from py3nvml import py3nvml" "import pynvml" \
+      --replace "py3nvml.py3nvml" "pynvml" \
+      --replace "py3nvml" "pynvml"
+  '';
+
+  nativeBuildInputs = [
+    wrapGAppsHook
+    pkg-config
+    meson
+    ninja
+    cmake
+    gobject-introspection
+    desktop-file-utils
+    pythonEnv
+  ];
+
+  buildInputs = [
+    gtk3
+    libdazzle
+    libappindicator-gtk3
+    libnotify
+  ];
+
+  # Avoid double wrapping
+  dontWrapGApps = true;
+
+  preFixup = ''
+    mv $out/bin/gwe $out/lib/gwe-bin
+
+    makeWrapper ${pythonEnv}/bin/python $out/bin/gwe \
+      --add-flags "$out/lib/gwe-bin" \
+      --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib" \
+      --prefix PATH : "${builtins.concatStringsSep ":" [ (lib.makeBinPath [ nvidia_x11 nvidia_x11.settings ]) "/run/wrappers/bin" ]}" \
+      ''${gappsWrapperArgs[@]}
+  '';
+
+  passthru.tests.version = testVersion { package = greenwithenvy; };
+
+  meta = with lib; {
+    description = "System utility designed to provide information, control the fans and overclock your NVIDIA card";
+    homepage = "https://gitlab.com/leinardi/gwe";
+    changelog = "https://gitlab.com/leinardi/gwe/-/releases/${version}";
+    mainProgram = "gwe";
+    platforms = platforms.linux;
+    license = licenses.gpl3Only;
+    maintainers = [ maintainers.ivar ];
+  };
+}
diff --git a/pkgs/tools/misc/gwe/default.nix b/pkgs/tools/misc/gwe/default.nix
deleted file mode 100644
index 79c590fe6b30..000000000000
--- a/pkgs/tools/misc/gwe/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, wrapGAppsHook
-, makeWrapper
-, pkg-config
-, meson
-, ninja
-, cmake
-, gobject-introspection
-, desktop-file-utils
-, python3
-, gtk3
-, libdazzle
-, libappindicator-gtk3
-, libnotify
-, nvidia_x11
- }:
-
-let
- pythonEnv = python3.withPackages (pypkgs: with pypkgs; [
-   injector
-   matplotlib
-   peewee
-   pynvml
-   pygobject3
-   xlib
-   pyxdg
-   requests
-   rx
-   gtk3
- ]);
-in stdenv.mkDerivation rec {
-  pname = "gwe";
-  version = "0.15.4";
-
-  src = fetchFromGitLab {
-    owner = "leinardi";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-7TVy9k61YA8tDXR2PC7TzwxKykWjnw8hQzgTQQIC0Zg=";
-  };
-
-  prePatch = ''
-    patchShebangs scripts/{make_local_manifest,meson_post_install}.py
-
-    substituteInPlace gwe/repository/nvidia_repository.py \
-      --replace "from py3nvml import py3nvml" "import pynvml" \
-      --replace "py3nvml.py3nvml" "pynvml" \
-      --replace "py3nvml" "pynvml"
-  '';
-
-  nativeBuildInputs = [
-    wrapGAppsHook
-    pkg-config
-    meson
-    ninja
-    cmake
-    gobject-introspection
-    desktop-file-utils
-    pythonEnv
-  ];
-
-  buildInputs = [
-    gtk3
-    libdazzle
-    libappindicator-gtk3
-    libnotify
-  ];
-
-  postInstall = ''
-    mv $out/bin/gwe $out/lib/gwe-bin
-
-    makeWrapper ${pythonEnv}/bin/python $out/bin/gwe \
-      --add-flags "$out/lib/gwe-bin" \
-      --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib" \
-      --prefix PATH : "${builtins.concatStringsSep ":" [ (lib.makeBinPath [ nvidia_x11 nvidia_x11.settings ]) "/run/wrappers/bin" ]}" \
-      --unset "SHELL" \
-      ''${gappsWrapperArgs[@]}
-  '';
-
-  meta = with lib; {
-    description = "System utility designed to provide information, control the fans and overclock your NVIDIA card";
-    homepage = "https://gitlab.com/leinardi/gwe";
-    platforms = platforms.linux;
-    license = licenses.gpl3Only;
-    maintainers = [ maintainers.ivar ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dc86887cba15..651bc4c37f06 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -462,6 +462,7 @@ mapAliases ({
   gupnp_igd = throw "'gupnp_igd' has been renamed to/replaced by 'gupnp-igd'"; # Converted to throw 2022-02-22
   gupnptools = throw "'gupnptools' has been renamed to/replaced by 'gupnp-tools'"; # Converted to throw 2022-02-22
   gutenberg = throw "'gutenberg' has been renamed to/replaced by 'zola'"; # Converted to throw 2022-02-22
+  gwe = greenwithenvy; # Added 2022-04-06
   gwtdragdrop = throw "gwtdragdrop was removed: abandoned by upstream"; # Added 2022-02-06
   gwtwidgets = throw "gwtwidgets was removed: unmaintained"; # Added 2022-02-06
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65c5b9e133f0..ae13cce0edf5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12764,10 +12764,6 @@ with pkgs;
 
   gprolog = callPackage ../development/compilers/gprolog { };
 
-  gwe = callPackage ../tools/misc/gwe {
-    nvidia_x11 = linuxPackages.nvidia_x11;
-  };
-
   gwt240 = callPackage ../development/compilers/gwt/2.4.0.nix { };
 
   idrisPackages = dontRecurseIntoAttrs (callPackage ../development/idris-modules {
@@ -25629,6 +25625,10 @@ with pkgs;
     jdk = jetbrains.jdk;
   };
 
+  greenwithenvy = callPackage ../tools/misc/greenwithenvy {
+    nvidia_x11 = linuxPackages.nvidia_x11;
+  };
+
   gspeech = callPackage ../applications/audio/gspeech { };
 
   haruna = libsForQt5.callPackage ../applications/video/haruna { };
