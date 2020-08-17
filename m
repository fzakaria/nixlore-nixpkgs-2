From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] labplot: init at 2.7.0
Date: Mon, 17 Aug 2020 08:13:54 +0000
Message-ID: <95661.patch.88bdc2eac910@nixpkgs.nixlore.dev>
In-Reply-To: <95661@nixpkgs.nixlore.dev>
References: <95661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95661/commits/88bdc2eac910fd6453c2c82cbdb3321a22453f45
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/labplot/default.nix          | 79 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/applications/science/misc/labplot/default.nix

diff --git a/pkgs/applications/science/misc/labplot/default.nix b/pkgs/applications/science/misc/labplot/default.nix
new file mode 100644
index 000000000000..51c7c7e07695
--- /dev/null
+++ b/pkgs/applications/science/misc/labplot/default.nix
@@ -0,0 +1,79 @@
+{ mkDerivation
+, stdenv
+, fetchFromGitHub
+# native
+, cmake
+, extra-cmake-modules
+# not native
+, qtserialport
+, kconfig
+, syntax-highlighting
+, karchive
+, kcrash
+, kconfigwidgets
+, knewstuff
+, kparts
+, gsl
+, liborigin
+, hdf5
+, fftw
+, netcdf
+, lz4
+, libzip
+, cfitsio
+, libcerf
+, shared-mime-info
+, poppler
+, cantor
+}:
+
+mkDerivation rec {
+  pname = "labplot";
+  version = "2.7.0";
+
+  src = fetchFromGitHub {
+    owner = "KDE";
+    repo = "labplot";
+    rev = version;
+    sha256 = "1h5qxkn3gkkx5x49zg260irdfznca9x9rqjm3b21dqp6nfk80dwk";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    qtserialport
+    liborigin
+    hdf5
+    fftw
+    netcdf
+    gsl
+    lz4
+    libzip
+    libcerf
+    cfitsio
+    shared-mime-info
+    cantor
+    poppler
+  ];
+
+  propagatedBuildInputs = [
+    kconfig
+    syntax-highlighting
+    kconfigwidgets
+    knewstuff
+    kparts
+    karchive
+    kcrash
+  ];
+
+  meta = with stdenv.lib; {
+    license = with stdenv.lib.licenses; [ gpl2 lgpl21 fdl12 ];
+    homepage = "https://labplot.kde.org/";
+    description = "Application for interactive graphing and analysis of scientific data";
+    maintainers = with maintainers; [ doronbehar ];
+    platforms = platforms.linux;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8a516ae8f15..714aa069aa16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20999,6 +20999,8 @@ in
     keditbookmarks kfind kfloppy kget kgpg khelpcenter kig kleopatra kmail kmix kmplot kolourpaint kompare konsole yakuake
     kpkpass kitinerary kontact korganizer krdc krfb ksystemlog ktouch kwalletmanager marble minuet okular picmi spectacle;
 
+  labplot = libsForQt5.callPackage ../applications/science/misc/labplot { };
+
   cantor = libsForQt5.callPackage ../applications/science/math/cantor { };
 
   analitza = libsForQt5.callPackage ../development/libraries/science/math/analitza {};
