From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] qt6.qtimageformats: init
Date: Sat, 16 Oct 2021 14:45:07 +0000
Message-ID: <141883.patch.2e47d2130661@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/2e47d2130661f456d252f73ca684010bfc1dba50
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtimageformats.nix        | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtimageformats.nix b/pkgs/development/libraries/qt-6/modules/qtimageformats.nix
index 52fa4d4ba8ff..95017d058ceb 100644
--- a/pkgs/development/libraries/qt-6/modules/qtimageformats.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtimageformats.nix
@@ -1,7 +1,15 @@
-{ qtModule, qtbase, libtiff }:
+{ qtModule
+, qtbase
+, libglvnd, vulkan-headers # TODO should be inherited from qtbase
+, libwebp
+, jasper
+, libmng
+, libtiff
+}:
 
 qtModule {
   pname = "qtimageformats";
   qtInputs = [ qtbase ];
-  propagatedBuildInputs = [ libtiff ];
+  buildInputs = [ libwebp jasper libmng libtiff libglvnd vulkan-headers ];
+  hasPlugins = true;
 }
