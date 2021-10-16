From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] qt6.qtsvg: init
Date: Sat, 16 Oct 2021 14:45:00 +0000
Message-ID: <141883.patch.2eb5a7d95080@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/2eb5a7d950801201f72a77257c1eae211f824532
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtsvg.nix          | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtsvg.nix b/pkgs/development/libraries/qt-6/modules/qtsvg.nix
index 59c7cf67448c..9ddceeccc747 100644
--- a/pkgs/development/libraries/qt-6/modules/qtsvg.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtsvg.nix
@@ -1,7 +1,20 @@
-{ qtModule, qtbase }:
+{ pkg-config
+, qtModule
+, qtbase
+, libwebp
+# FIXME not found by cmake: libwebp-1.1.0/lib/libwebp.so.7.1.0
+, jasper
+, libmng
+, zlib
+, libglvnd
+, libxkbcommon
+, vulkan-headers
+}:
 
 qtModule {
   pname = "qtsvg";
-  qtInputs = [ qtbase ];
-  outputs = [ "out" "dev" "bin" ];
+  qtInputs = [ qtbase libwebp jasper libmng zlib pkg-config
+    libglvnd libxkbcommon # TODO these should be inherited from qtbase
+  ];
+  outputs = [ "out" "dev" ];
 }
