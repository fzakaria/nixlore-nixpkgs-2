From: "neverupdate" <sotospeak@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feather-wallet: init at 2.1.0
Date: Sat, 13 Aug 2022 05:20:13 +0000
Message-ID: <186382.patch.8bce1f8890a4@nixpkgs.nixlore.dev>
In-Reply-To: <186382@nixpkgs.nixlore.dev>
References: <186382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186382/commits/8bce1f8890a46f5af39d727d98f33876c2d69197
X-GitHub-Login: neverupdate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++
 .../feather-wallet/config_fix.patch           | 12 +++
 .../blockchains/feather-wallet/default.nix    | 84 +++++++++++++++++++
 .../feather-wallet/install_fix.patch          | 11 +++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 115 insertions(+)
 create mode 100644 pkgs/applications/blockchains/feather-wallet/config_fix.patch
 create mode 100644 pkgs/applications/blockchains/feather-wallet/default.nix
 create mode 100644 pkgs/applications/blockchains/feather-wallet/install_fix.patch

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dfe49de5e371..13998db544e8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14967,4 +14967,10 @@
     github = "yisuidenghua";
     githubId = 102890144;
   };
+  neverupdate = {
+    email = "sotospeak@tuta.io";
+    name = "neverupdate";
+    github = "neverupdate";
+    githubId = 109185139;
+  };
 }
diff --git a/pkgs/applications/blockchains/feather-wallet/config_fix.patch b/pkgs/applications/blockchains/feather-wallet/config_fix.patch
new file mode 100644
index 000000000000..9a0ad8e6e9c7
--- /dev/null
+++ b/pkgs/applications/blockchains/feather-wallet/config_fix.patch
@@ -0,0 +1,12 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt                                                                                                 
+index ce8c9fb..93b85a4 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -152,6 +152,7 @@ if(TOR_DIR)
+     message(STATUS "Embedding Tor binaries at ${TOR_DIR}")
+ else()
+     message(STATUS "Skipping Tor inclusion because -DTOR_DIR=Off")
++    configure_file("cmake/config-feather.h.cmake" "${CMAKE_CURRENT_SOURCE_DIR}/src/config-feather.h")
+ endif()
+ 
+ if(MINGW)
diff --git a/pkgs/applications/blockchains/feather-wallet/default.nix b/pkgs/applications/blockchains/feather-wallet/default.nix
new file mode 100644
index 000000000000..501026cd06be
--- /dev/null
+++ b/pkgs/applications/blockchains/feather-wallet/default.nix
@@ -0,0 +1,84 @@
+{ lib, stdenv, wrapQtAppsHook, makeDesktopItem
+, fetchFromGitHub, fetchgit
+, git, cmake, qttools, pkg-config
+, qtbase, qtwebsockets, qtsvg
+, miniupnpc, unbound, readline
+, boost, libunwind, libsodium, pcsclite
+, randomx, zeromq, libgcrypt, libgpg-error
+, hidapi, rapidjson, qrencode, zbar, expat
+, libzip, libusb1, protobuf, python3
+}:
+
+stdenv.mkDerivation rec {
+  pname = "feather-wallet";
+  version = "2.1.0";
+
+  src = fetchgit {
+    url = "https://github.com/feather-wallet/feather.git";
+    rev = version;
+    sha256 = "gPNDd4hRwRCAQcvF3B+LG3tYFBkvFl5uIuF50CLcPm8=";
+    fetchSubmodules = true;
+    leaveDotGit = true;
+  };
+
+  nativeBuildInputs = [
+    cmake pkg-config wrapQtAppsHook
+    (lib.getDev qttools)
+  ];
+
+  buildInputs = [
+    qtbase qtwebsockets qtsvg
+    miniupnpc unbound readline
+    randomx libgcrypt libgpg-error
+    boost libunwind libsodium pcsclite
+    zeromq hidapi rapidjson qrencode zbar expat
+    libusb1 protobuf libzip git
+  ];
+
+  patches = [
+    ./config_fix.patch
+    ./install_fix.patch
+  ];
+
+  desktopItem = makeDesktopItem {
+    name = "feather-wallet";
+    exec = "feather";
+    icon = "feather-wallet";
+    desktopName = "Feather";
+    genericName = "Wallet";
+    categories  = [ "Utility" ];
+  };
+
+  postInstall = ''
+    # install desktop entry
+    install -Dm644 -t $out/share/applications \
+      ${desktopItem}/share/applications/*
+
+    # install icons
+    for n in 32 48 64 96 128 256; do
+      size=$n"x"$n
+      install -Dm644 \
+        -t $out/share/icons/hicolor/$size/apps/feather-wallet.png \
+        $src/src/assets/images/appicons/$size.png
+    done;
+  '';
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+  ] ++ (if stdenv.hostPlatform.system == "x86_64-linux" then [
+    "-DARCH=x86-64"
+    "-DBUILD_TAG=\"linux-x64\""
+  ] else if stdenv.hostPlatform.system == "aarch64-linux" then [
+    "-DARCH=armv8-a"
+    "-DBUILD_TAG=\"linux-armv8\""
+  ] else throw "Architecture not supported");
+
+  meta = with lib; {
+    description  = "A free Monero desktop wallet";
+    homepage     = "https://featherwallet.org/";
+    license      = licenses.bsd3;
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    maintainers  = with maintainers; [ neverupdate ];
+  };
+}
+
diff --git a/pkgs/applications/blockchains/feather-wallet/install_fix.patch b/pkgs/applications/blockchains/feather-wallet/install_fix.patch
new file mode 100644
index 000000000000..1e031cf0d35d
--- /dev/null
+++ b/pkgs/applications/blockchains/feather-wallet/install_fix.patch
@@ -0,0 +1,11 @@
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 481874d..6dbe2b2 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -302,5 +302,5 @@ if(APPLE)
+ endif()
+ 
+ install(TARGETS feather
+-        DESTINATION ${CMAKE_INSTALL_PREFIX}
++        DESTINATION ${CMAKE_INSTALL_PREFIX}/bin
+ )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19bffe765ab5..f67d4defb362 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32158,6 +32158,8 @@ with pkgs;
     boost = boost17x;
   };
 
+  feather-wallet = qt6.callPackage ../applications/blockchains/feather-wallet { };
+
   oxen = callPackage ../applications/blockchains/oxen
     { stdenv = gcc10StdenvCompat; boost = boost17x; };
 
