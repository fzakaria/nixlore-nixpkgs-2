From: "Ethan Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bitflowers: init at 2.0
Date: Sat, 27 Mar 2021 22:32:24 +0000
Message-ID: <117846.patch.6b2ad760cdcf@nixpkgs.nixlore.dev>
In-Reply-To: <117846@nixpkgs.nixlore.dev>
References: <117846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117846/commits/6b2ad760cdcf47bb2169b0c4e6b2a2b98e4dcd5f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/bitflowers/default.nix        | 88 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/applications/blockchains/bitflowers/default.nix

diff --git a/pkgs/applications/blockchains/bitflowers/default.nix b/pkgs/applications/blockchains/bitflowers/default.nix
new file mode 100644
index 000000000000..d346ab184e38
--- /dev/null
+++ b/pkgs/applications/blockchains/bitflowers/default.nix
@@ -0,0 +1,88 @@
+{ lib, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, bitcoin
+, libtool
+, libglvnd
+, miniupnpc
+, db
+, qt4
+, gl117
+, zmqpp
+, qtbase
+, qtmultimedia
+, qmake
+, qtcreator
+, qttools
+, boost
+, libdbusmenu
+, qrencode
+, protobuf
+, protobufc
+, wrapQtAppsHook }:
+
+stdenv.mkDerivation rec {
+  pname = "bitflowers";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "Crypto-city";
+    repo = "bitFlowers";
+    rev = "v${version}";
+    sha256 = "nL8fxb1auboXVQdpy4lkZ09GiORmj56FqzGpr6VK9jI=";
+  };
+
+  qmakeFlags = [ "bitFlowers-qt.pro" ];
+
+  nativeBuildInputs = [
+    qmake
+    qt4
+    qtbase
+    bitcoin
+    gl117
+    libdbusmenu
+    qtmultimedia
+    db
+    qrencode
+    qtcreator
+    qttools
+    wrapQtAppsHook
+    libtool
+    libglvnd
+    zmqpp
+    protobuf
+    miniupnpc
+    protobufc
+  ];
+
+  buildInputs = [
+    wrapQtAppsHook
+    qt4
+    qttools
+    libdbusmenu
+    qrencode
+    qtbase
+    bitcoin
+    qtmultimedia
+
+    zmqpp
+    protobuf
+    protobufc
+    db
+    libtool
+    boost
+    miniupnpc
+    gl117
+    libglvnd
+  ];
+  meta = with lib; {
+    homepage = "https://bit-flowers.com/";
+    longDescription = ''
+      bitFlowers; a Crypto-city crypto currency project, which aims to provide eGifting 
+      functionality directly in the core of the bitFlowers wallet. 
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11e63f5b3c0d..706fad2a55aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3120,6 +3120,8 @@ in
   birdfont = callPackage ../tools/misc/birdfont { };
   xmlbird = callPackage ../tools/misc/birdfont/xmlbird.nix { stdenv = gccStdenv; };
 
+  bitflowers = libsForQt5.callPackage ../applications/blockchains/bitflowers/default.nix { };
+
   blastem = callPackage ../misc/emulators/blastem {
     inherit (python27Packages) pillow;
   };
