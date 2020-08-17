From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] analitza: init at 20.08.0
Date: Mon, 17 Aug 2020 08:13:52 +0000
Message-ID: <95661.patch.864bc8edce72@nixpkgs.nixlore.dev>
In-Reply-To: <95661@nixpkgs.nixlore.dev>
References: <95661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95661/commits/864bc8edce72b3576c8d794207005646818e781c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/analitza/default.nix         | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/analitza/default.nix

diff --git a/pkgs/development/libraries/science/math/analitza/default.nix b/pkgs/development/libraries/science/math/analitza/default.nix
new file mode 100644
index 000000000000..2b93dbbf0440
--- /dev/null
+++ b/pkgs/development/libraries/science/math/analitza/default.nix
@@ -0,0 +1,51 @@
+{ stdenv
+, fetchurl
+, mkDerivation
+# native
+, cmake
+, extra-cmake-modules
+, kdoctools
+, qttools
+# not native
+, eigen
+, qtbase
+}:
+
+mkDerivation rec {
+  pname = "analitza";
+  version = "20.08.0";
+
+  src = fetchurl {
+    url = "https://download.kde.org/stable/release-service/${version}/src/${pname}-${version}.tar.xz";
+    sha256 = "18as819f5yi2gk1v42smhvil9vk6m254amqfcvszqmz5676mxg2i";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    kdoctools
+    qttools
+  ];
+  buildInputs = [
+    eigen
+    qtbase
+  ];
+  outputs = [ "out" "dev" ];
+  doCheck = true;
+  # Disable failing tests - due to Xorg not available
+  preConfigure = ''
+    sed -i '/add_subdirectory(tests)/d' analitzaplot/CMakeLists.txt
+  '';
+  # Make tests succeed
+  preCheck = ''
+    export LD_LIBRARY_PATH="$(pwd)/analitza:$(pwd)/analitzagui:$(pwd)/analitzaplot:$(pwd)/analitzawidgets:$(pwd)/declarative''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
+  '';
+
+  meta = with stdenv.lib; {
+    license = with stdenv.lib.licenses; [ gpl2 lgpl21 fdl12 ];
+    homepage = "https://github.com/KDE/analitza";
+    description = "Application for interactive graphing and analysis of scientific data";
+    maintainers = with maintainers; [ doronbehar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f961adcf2699..74755f8048fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20999,6 +20999,8 @@ in
     keditbookmarks kfind kfloppy kget kgpg khelpcenter kig kleopatra kmail kmix kmplot kolourpaint kompare konsole yakuake
     kpkpass kitinerary kontact korganizer krdc krfb ksystemlog ktouch kwalletmanager marble minuet okular picmi spectacle;
 
+  analitza = libsForQt5.callPackage ../development/libraries/science/math/analitza {};
+
   okteta = libsForQt5.callPackage ../applications/editors/okteta { };
 
   k4dirstat = libsForQt5.callPackage ../applications/misc/k4dirstat { };
