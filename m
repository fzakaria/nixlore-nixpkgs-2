From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] qt6.qtwebchannel: init at 6.2.2
Date: Sat, 16 Oct 2021 14:45:54 +0000
Message-ID: <141883.patch.20a0975e2683@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/20a0975e268399d04cd261cd28170cf7bc26efdd
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-6/modules/qtwebchannel.nix   | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebchannel.nix b/pkgs/development/libraries/qt-6/modules/qtwebchannel.nix
index f49e9e234901..873b0574e5d1 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebchannel.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebchannel.nix
@@ -1,8 +1,23 @@
-{ qtModule, qtbase, qtdeclarative }:
+{ qtModule
+, qtbase
+, qtdeclarative
+, qtwebsockets
+, openssl
+
+, libglvnd, libxkbcommon, vulkan-headers, libX11, libXcomposite
+}:
 
 qtModule {
   pname = "qtwebchannel";
-  qtInputs = [ qtbase qtdeclarative ];
-  outputs = [ "out" "dev" "bin" ];
+  qtInputs = [ qtbase qtdeclarative qtwebsockets ];
+  buildInputs = [
+    openssl
+    # FIXME should be propagated by qtbase
+    libglvnd libxkbcommon vulkan-headers libX11 libXcomposite
+  ];
+  outputs = [ "out" "dev" ];
+  # FIXME qt6: set this automatically
+  preConfigure = ''
+    export QT_ADDITIONAL_PACKAGES_PREFIX_PATH="${qtdeclarative.dev}:${qtwebsockets.dev}"
+  '';
 }
-
