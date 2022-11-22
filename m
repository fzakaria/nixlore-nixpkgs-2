From: "gp2112" <me@guip.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] i2p: update maintainers
Date: Tue, 22 Nov 2022 01:09:24 +0000
Message-ID: <202275.patch.3e0a478e83e1@nixpkgs.nixlore.dev>
In-Reply-To: <202275@nixpkgs.nixlore.dev>
References: <202275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202275/commits/3e0a478e83e18a2cd44005d07d4fd9fafb28fe3a
X-GitHub-Login: gp2112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/feather/default.nix           | 99 +++++++++++++++++++
 pkgs/tools/networking/i2p/default.nix         |  2 +-
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 102 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/blockchains/feather/default.nix

diff --git a/pkgs/applications/blockchains/feather/default.nix b/pkgs/applications/blockchains/feather/default.nix
new file mode 100644
index 000000000000..9ebf79e2c1df
--- /dev/null
+++ b/pkgs/applications/blockchains/feather/default.nix
@@ -0,0 +1,99 @@
+{ lib, stdenv, cmake, ccache
+, fetchFromGitHub
+, qtbase, qtsvg
+, qtwebsockets
+, wrapQtAppsHook
+, qrencode, zbar
+, unbound, boost
+, libzip, hidapi
+, protobuf, makeDesktopItem
+, tor, libgcrypt
+, libsodium, expat
+, openssl, pkg-config
+, zlib, git, monero-cli
+}:
+
+
+stdenv.mkDerivation rec {
+  pname = "feather";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "feather-wallet";
+    repo = "feather";
+    rev = version;
+    sha256 = "sha256-0cVuOYinhHKfeiQcZX3vvSsd+jTbTxFRh0qHhxXF76Y=";
+    fetchSubmodules = true;
+  };
+
+
+  nativeBuildInputs = [
+    cmake ccache
+    wrapQtAppsHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    qtbase qtsvg qtwebsockets
+    qrencode unbound
+    libzip hidapi boost
+    protobuf libgcrypt tor
+    openssl libsodium expat
+    libgcrypt zbar zlib
+  ];
+
+
+  polyseed = fetchFromGitHub {
+    owner = "tevador";
+    repo = "polyseed";
+    rev = "e38516561c647522e2e2608f13eabdeab61d9a5d";
+    sha256 = "sha256-Eg9Nj95OYXQ9tSPTtk4xiefZDfp+zF6G/RWGxR16owA=";
+  };
+
+  singleapplication = fetchFromGitHub {
+    owner = "itay-grudev";
+    repo = "SingleApplication";
+    rev = "3e8e85d1a487e433751711a8a090659684d42e3b";
+    sha256 = "sha256-4UeJgSzXChzRi9azjG9k6pYRLok5Fan9b84BCCesLBs=";
+  };
+
+  postUnpack = ''
+    cp -r ${monero-cli.source}/* source/monero
+    cp -r ${polyseed}/* source/src/third-party/polyseed
+    cp -r ${singleapplication}/* source/src/third-party/singleapplication
+    chmod -R +w source/monero
+    chmod -R +w source/src/third-party
+  '';
+
+  cmakeFlags = [
+    "-DTOR_DIR=${tor}/bin"
+    "-DTOR_VERSION=${tor.version}"
+  ];
+
+  desktopItem = makeDesktopItem rec {
+    name = "feather";
+    exec = name;
+    icon = name;
+    desktopName = "Feather";
+    genericName = "Wallet";
+    categories  = [ "Network" "Utility" ];
+  };
+
+  postInstall = ''
+    # install desktop entry
+    install -Dm644 -t $out/share/applications \
+      ${desktopItem}/share/applications/*
+    # install icons
+    install -Dm644 $src/src/assets/images/feather.png \
+      $out/share/pixmaps/feather.png
+  '';
+
+  meta = with lib; {
+    description  = "A free Monero desktop wallet";
+    homepage     = "https://featherwallet.org";
+    license      = licenses.bsd3;
+    platforms    = [ "x86_64-linux" ];
+    maintainers  = with maintainers; [ gp2112 ];
+  };
+
+}
diff --git a/pkgs/tools/networking/i2p/default.nix b/pkgs/tools/networking/i2p/default.nix
index 2eb1cd953540..8aeb81a10eed 100644
--- a/pkgs/tools/networking/i2p/default.nix
+++ b/pkgs/tools/networking/i2p/default.nix
@@ -51,6 +51,6 @@ stdenv.mkDerivation rec {
     ];
     license = licenses.gpl2;
     platforms = [ "x86_64-linux" "i686-linux" ];
-    maintainers = with maintainers; [ joelmo ];
+    maintainers = with maintainers; [ joelmo gp2112 ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd2d5ab061be..c9bbf970d0f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33349,6 +33349,8 @@ with pkgs;
 
   faraday = callPackage ../applications/blockchains/faraday { };
 
+  feather = libsForQt5.callPackage ../applications/blockchains/feather { };
+
   fulcrum = libsForQt5.callPackage ../applications/blockchains/fulcrum { };
 
   go-ethereum = callPackage ../applications/blockchains/go-ethereum {
