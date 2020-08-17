From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cantor: init at 20.08.0
Date: Mon, 17 Aug 2020 08:13:53 +0000
Message-ID: <95661.patch.a4e15443d3b8@nixpkgs.nixlore.dev>
In-Reply-To: <95661@nixpkgs.nixlore.dev>
References: <95661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95661/commits/a4e15443d3b85629f10434beb70e10a2e4d42024
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/cantor/default.nix           | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/applications/science/math/cantor/default.nix

diff --git a/pkgs/applications/science/math/cantor/default.nix b/pkgs/applications/science/math/cantor/default.nix
new file mode 100644
index 000000000000..5cbda45e7b2a
--- /dev/null
+++ b/pkgs/applications/science/math/cantor/default.nix
@@ -0,0 +1,71 @@
+{ mkDerivation
+, stdenv
+, fetchurl
+# native
+, cmake
+, extra-cmake-modules
+, kdoctools
+# not native
+, qtxmlpatterns
+, kconfig
+, kconfigwidgets
+, syntax-highlighting
+, karchive
+, kcrash
+, knewstuff
+, kparts
+, ktexteditor
+, poppler
+, kpty
+, libqalculate
+, luajit
+, analitza
+, libspectre
+}:
+
+mkDerivation rec {
+  pname = "cantor";
+  version = "20.08.0";
+
+  src = fetchurl {
+    url = "https://download.kde.org/stable/release-service/${version}/src/${pname}-${version}.tar.xz";
+    sha256 = "10jhf4k7ly12mcvkrpc3cfv8kfbsvfn0sf22xbq2jfgmhgvsnjqx";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    kdoctools
+  ];
+
+  buildInputs = [
+    qtxmlpatterns
+    poppler
+    libqalculate
+    luajit
+    analitza
+    libspectre
+  ];
+
+  propagatedBuildInputs = [
+    kconfig
+    kconfigwidgets
+    syntax-highlighting
+    karchive
+    kcrash
+    knewstuff
+    kparts
+    ktexteditor
+    kpty
+  ];
+  # All tests fail due to Xorg not available.
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    license = with stdenv.lib.licenses; [ gpl2 lgpl21 fdl12 ];
+    homepage = "https://github.com/KDE/cantor";
+    description = "Application that lets you use your favorite mathematical applications from within a nice KDE-integrated Worksheet Interface";
+    maintainers = with maintainers; [ doronbehar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74755f8048fe..a8a516ae8f15 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20999,6 +20999,8 @@ in
     keditbookmarks kfind kfloppy kget kgpg khelpcenter kig kleopatra kmail kmix kmplot kolourpaint kompare konsole yakuake
     kpkpass kitinerary kontact korganizer krdc krfb ksystemlog ktouch kwalletmanager marble minuet okular picmi spectacle;
 
+  cantor = libsForQt5.callPackage ../applications/science/math/cantor { };
+
   analitza = libsForQt5.callPackage ../development/libraries/science/math/analitza {};
 
   okteta = libsForQt5.callPackage ../applications/editors/okteta { };
