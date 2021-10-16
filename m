From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] qt6.qt5compat: add qtdeclarative TODO fixup 2d110ab57
Date: Sat, 16 Oct 2021 14:45:25 +0000
Message-ID: <141883.patch.9218a92d0b9d@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/9218a92d0b9d53a134ca8eba1b79a30f0afca95f
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qt5compat.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qt5compat.nix b/pkgs/development/libraries/qt-6/modules/qt5compat.nix
index 93156d289110..07c31a5eda78 100644
--- a/pkgs/development/libraries/qt-6/modules/qt5compat.nix
+++ b/pkgs/development/libraries/qt-6/modules/qt5compat.nix
@@ -1,6 +1,7 @@
 { qtModule
 , qtbase
 , libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
+, qtdeclarative # TODO verify
 , libiconv
 # FIXME Configure summary: qt5compat is not using libiconv. bug in qt6?
 , icu
@@ -9,7 +10,6 @@
 
 qtModule {
   pname = "qt5compat";
-  qtInputs = [ qtbase ]; # TODO qtquick
+  qtInputs = [ qtbase qtdeclarative ];
   buildInputs = [ libiconv icu openssl openssl.dev libglvnd libxkbcommon vulkan-headers ];
-  outputs = [ "out" "dev" ];
 }
