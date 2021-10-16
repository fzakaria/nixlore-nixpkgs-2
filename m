From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] qt6.qtdeclarative: init 6.2.0
Date: Sat, 16 Oct 2021 14:45:16 +0000
Message-ID: <141883.patch.013cf5ec5536@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/013cf5ec553639ab95b686a63888c8042c9c2909
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtdeclarative.nix         | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
index f19074e08a0c..35382f9f2c78 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
@@ -1,9 +1,15 @@
-{ qtModule, lib, python3, qtbase, qtsvg }:
+{ qtModule
+, qtbase
+, libglvnd, libxkbcommon, vulkan-headers # TODO should be inherited from qtbase
+, qtshadertools
+, openssl
+, python3
+}:
 
 qtModule {
   pname = "qtdeclarative";
-  qtInputs = [ qtbase qtsvg ];
-  nativeBuildInputs = [ python3 ];
+  qtInputs = [ qtbase qtshadertools ];
+  buildInputs = [ openssl openssl.dev python3 libglvnd libxkbcommon vulkan-headers ];
   outputs = [ "out" "dev" "bin" ];
   preConfigure = ''
     NIX_CFLAGS_COMPILE+=" -DNIXPKGS_QML2_IMPORT_PREFIX=\"$qtQmlPrefix\""
