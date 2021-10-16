From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] qt6.qtsvg: fix for new qtModule interface TODO rebase: fixup to 15d1548
Date: Sat, 16 Oct 2021 14:45:06 +0000
Message-ID: <141883.patch.74def2f4748a@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/74def2f4748a274bb85f6eb062d8baac6f130a9d
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtsvg.nix            | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtsvg.nix b/pkgs/development/libraries/qt-6/modules/qtsvg.nix
index 9ddceeccc747..69e5f79adb1b 100644
--- a/pkgs/development/libraries/qt-6/modules/qtsvg.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtsvg.nix
@@ -1,20 +1,17 @@
-{ pkg-config
-, qtModule
+{ qtModule
 , qtbase
+, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
 , libwebp
-# FIXME not found by cmake: libwebp-1.1.0/lib/libwebp.so.7.1.0
 , jasper
 , libmng
 , zlib
-, libglvnd
-, libxkbcommon
-, vulkan-headers
+, pkg-config # find libwebp
 }:
 
 qtModule {
   pname = "qtsvg";
-  qtInputs = [ qtbase libwebp jasper libmng zlib pkg-config
-    libglvnd libxkbcommon # TODO these should be inherited from qtbase
-  ];
-  outputs = [ "out" "dev" ];
+  qtInputs = [ qtbase ];
+  buildInputs = [ libwebp jasper libmng zlib libglvnd libxkbcommon vulkan-headers ];
+  nativeBuildInputs = [ pkg-config ];
+  hasPlugins = true;
 }
