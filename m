From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kinfocenter: create symlink manually
Date: Mon, 28 Dec 2020 07:59:21 +0000
Message-ID: <107781.patch.e1052cdfeb12@nixpkgs.nixlore.dev>
In-Reply-To: <107781@nixpkgs.nixlore.dev>
References: <107781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107781/commits/e1052cdfeb1285c1c6acc33024b149d0065e0a4d
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/kinfocenter.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/plasma-5/kinfocenter.nix b/pkgs/desktops/plasma-5/kinfocenter.nix
index c8213482d79d..9211df03c017 100644
--- a/pkgs/desktops/plasma-5/kinfocenter.nix
+++ b/pkgs/desktops/plasma-5/kinfocenter.nix
@@ -4,8 +4,9 @@
   qtbase,
   kcmutils, kcompletion, kconfig, kconfigwidgets, kcoreaddons, kdbusaddons,
   kdeclarative, kdelibs4support, ki18n, kiconthemes, kio, kirigami2, kpackage,
-  kservice, kwayland, kwidgetsaddons, kxmlgui, libraw1394, libGLU, pciutils,
-  solid
+  kservice, kwayland, kwidgetsaddons, kxmlgui,
+  systemsettings,
+  libraw1394, libGLU, pciutils, solid,
 }:
 
 mkDerivation {
@@ -17,4 +18,9 @@ mkDerivation {
     kdeclarative kdelibs4support ki18n kiconthemes kio kirigami2 kpackage
     kservice kwayland kwidgetsaddons kxmlgui libraw1394 libGLU pciutils solid
   ];
+
+  # it doesn't detect systemsettings when added to buildInputs so manually symlink it
+  postInstall = ''
+    ln -sf ${systemsettings}/bin/systemsettings5 $out/bin/kinfocenter
+  '';
 }
