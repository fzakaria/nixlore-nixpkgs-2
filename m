From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] qt6.qtwayland: add dependencies TODO rebase: fixup to e58d329
Date: Sat, 16 Oct 2021 14:45:09 +0000
Message-ID: <141883.patch.4403f2615667@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/4403f26156679096b1695f2368dc5fc2c62a152f
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/qt-6/modules/qtwayland.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index 7179ee1c24b3..11286157e8eb 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -1,14 +1,18 @@
 { qtModule
 , qtbase
-, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
+
+, libglvnd, libxkbcommon, vulkan-headers, libX11, libXcomposite
+# TODO should be inherited from qtbase
+
 , wayland
+, pkg-config
+, xlibs
 }:
 
-# TODO? enable more Qt Wayland Drivers
-
 qtModule {
   pname = "qtwayland";
   qtInputs = [ qtbase ];
-  buildInputs = [ wayland libglvnd libxkbcommon vulkan-headers ];
+  buildInputs = [ wayland pkg-config xlibs.libxcb xlibs.libxcb.dev
+    libglvnd libxkbcommon vulkan-headers libX11 libXcomposite ];
   hasPlugins = true;
 }
