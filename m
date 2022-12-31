From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] qt6.qtbase: remove valgrind from propagatedBuildInputs
Date: Sat, 31 Dec 2022 01:40:26 +0000
Message-ID: <208440.patch.60f6a46bbd29@nixpkgs.nixlore.dev>
In-Reply-To: <208440@nixpkgs.nixlore.dev>
References: <208440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208440/commits/60f6a46bbd29b6a9f7e7a0ae8b42ddc1b02f2b40
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reduces the build-time closure and the runtime closure of packages accidentally referencing qtbase.dev by nearly 600M
---
 pkgs/development/libraries/qt-6/modules/qtbase.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index 5bbed5cb51e5..dc40394a4715 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -31,7 +31,6 @@
 , libsepol
 , vulkan-headers
 , vulkan-loader
-, valgrind
 , libthai
 , libdrm
 , libdatrie
@@ -140,7 +139,6 @@ stdenv.mkDerivation rec {
     libthai
     libdrm
     libdatrie
-    valgrind
     udev
     # Text rendering
     fontconfig
