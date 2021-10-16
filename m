From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] qt6.qtwebsockets: init at 6.2.2
Date: Sat, 16 Oct 2021 14:45:53 +0000
Message-ID: <141883.patch.e9516493b8b6@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/e9516493b8b6de278d6d00b2f5db123c6e6edace
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtwebsockets.nix   | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebsockets.nix b/pkgs/development/libraries/qt-6/modules/qtwebsockets.nix
index 540fcade73c9..8eec3b2daaed 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebsockets.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebsockets.nix
@@ -1,7 +1,22 @@
-{ qtModule, qtbase, qtdeclarative }:
+{ qtModule
+, qtbase
+, qtdeclarative
+, openssl
+
+, libglvnd, libxkbcommon, vulkan-headers, libX11, libXcomposite
+}:
 
 qtModule {
   pname = "qtwebsockets";
   qtInputs = [ qtbase qtdeclarative ];
-  outputs = [ "out" "dev" "bin" ];
+  outputs = [ "out" "dev" ];
+  buildInputs = [
+    openssl
+    # FIXME should be propagated by qtbase
+    libglvnd libxkbcommon vulkan-headers libX11 libXcomposite
+  ];
+  # FIXME qt6: set this automatically
+  preConfigure = ''
+    export QT_ADDITIONAL_PACKAGES_PREFIX_PATH="${qtdeclarative.dev}"
+  '';
 }
