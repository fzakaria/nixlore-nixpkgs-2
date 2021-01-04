From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/34] lomiri.ubuntu-ui-toolkit: Fix build, add meta
Date: Mon, 04 Jan 2021 02:49:46 +0000
Message-ID: <108366.patch.9b64e565fae2@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/9b64e565fae2cea0def4ac20ba81cd24cd958ee7
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/ubuntu-ui-toolkit/default.nix      | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/desktops/lomiri/ubuntu-ui-toolkit/default.nix b/pkgs/desktops/lomiri/ubuntu-ui-toolkit/default.nix
index 57632999874b..0587e5ae4603 100644
--- a/pkgs/desktops/lomiri/ubuntu-ui-toolkit/default.nix
+++ b/pkgs/desktops/lomiri/ubuntu-ui-toolkit/default.nix
@@ -25,6 +25,8 @@ mkDerivation rec {
   buildInputs = [ qtbase glib libnih qtpim qtquickcontrols2 qtsystems lttng-ust qtgraphicaleffects qtfeedback python3 ];
 
   postPatch = ''
+    substituteInPlace features/ubuntu_common.prf \
+      --replace 'CONFIG += warnings_are_errors' 'CONFIG += warnings_are_errors''\nQMAKE_CXXFLAGS_WARN_ON += -Wno-error=deprecated-declarations'
     substituteInPlace tests/unit/plugin_dependency.pri \
       --replace '-Werror' '-Werror -Wno-error=deprecated-declarations'
     substituteInPlace tests/tests.pro \
@@ -75,4 +77,25 @@ mkDerivation rec {
         --replace "includedir=${qtbase.dev}" 'includedir=''\${prefix}'
     done
   '';
+
+  meta = with lib; {
+    description = "The Ubuntu UI toolkit used in Ubuntu Touch";
+    longDescription = ''
+      This project consists of a set of QML components to ease the creation of
+      beautiful applications in QML for Ubuntu.
+
+      QML alone lacks built-in components for basic widgets like Button, Slider,
+      Scrollbar, etc, meaning a developer has to build them from scratch.
+      This toolkit aims to stop this duplication of work, supplying beautiful
+      components ready-made and with a clear and consistent API.
+
+      These components are fully themeable so the look and feel can be easily
+      customized. Resolution independence technology is built in so UIs are scaled to
+      best suit the display.
+    '';
+    homepage = "https://launchpad.net/ubuntu-ui-toolkit";
+    license = with licenses; [ lgpl3Only cc-by-sa-30 ];
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
 }
