From: "Martino Fontana" <tinozzo123@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kinfocenter: add optional dependencies to path
Date: Fri, 24 Jun 2022 17:20:20 +0000
Message-ID: <178883.patch.04725d89d0a2@nixpkgs.nixlore.dev>
In-Reply-To: <178883@nixpkgs.nixlore.dev>
References: <178883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178883/commits/04725d89d0a2465d068c66caa9504d802ff3a6aa
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/kinfocenter.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/plasma-5/kinfocenter.nix b/pkgs/desktops/plasma-5/kinfocenter.nix
index c63d22858a55..8b8cd0c71a28 100644
--- a/pkgs/desktops/plasma-5/kinfocenter.nix
+++ b/pkgs/desktops/plasma-5/kinfocenter.nix
@@ -24,6 +24,11 @@
 , libraw1394
 , libGLU
 , pciutils
+, aha
+, glxinfo
+, vulkan-tools
+, wayland-utils
+, xdpyinfo
 }:
 
 mkDerivation {
@@ -53,10 +58,12 @@ mkDerivation {
     libGLU
     pciutils
   ];
-  preFixup = ''
-    # fix wrong symlink of infocenter pointing to a 'systemsettings5' binary in
-    # the same directory, while it is actually located in a completely different
-    # store path
-    ln -sf ${lib.getBin systemsettings}/bin/systemsettings5 $out/bin/kinfocenter
+  postFixup = ''
+    rm $out/bin/kinfocenter
+    # 'kinfocenter' simply opens 'systemsettings5', which checks
+    # the executable name to see in which mode it should open
+    makeWrapper ${lib.getBin systemsettings}/bin/systemsettings5 $out/bin/kinfocenter \
+      --argv0 $pname \
+      --prefix PATH : ${lib.makeBinPath [ aha glxinfo pciutils vulkan-tools wayland-utils xdpyinfo ]}
   '';
 }
