From: "vertiond" <vertion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vertcoin: 0.15.0.1 -> 0.18.0
Date: Wed, 13 Apr 2022 22:00:12 +0000
Message-ID: <168552.patch.6c0382cc9021@nixpkgs.nixlore.dev>
In-Reply-To: <168552@nixpkgs.nixlore.dev>
References: <168552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168552/commits/6c0382cc9021e7f2520602b238dd5a4f06197690
X-GitHub-Login: vertiond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |   6 +
 .../blockchains/vertcoin/default.nix          | 122 +++++++++++-------
 pkgs/top-level/all-packages.nix               |  10 +-
 3 files changed, 90 insertions(+), 48 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1bb79d0c44e6..2c82a2a619a6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13121,6 +13121,12 @@
     githubId = 245573;
     name = "Dmitry Kalinkin";
   };
+  vertion = {
+    email = "vertion@protonmail.com";
+    github = "vertiond";
+    githubId = 35286924;
+    name = "vertion";
+  };
   vidbina = {
     email = "vid@bina.me";
     github = "vidbina";
diff --git a/pkgs/applications/blockchains/vertcoin/default.nix b/pkgs/applications/blockchains/vertcoin/default.nix
index acb02298e116..c615d6aeefdf 100644
--- a/pkgs/applications/blockchains/vertcoin/default.nix
+++ b/pkgs/applications/blockchains/vertcoin/default.nix
@@ -1,69 +1,101 @@
-{ lib, stdenv
-, fetchFromGitHub
-, openssl
-, boost
-, libevent
+{ lib
+, stdenv
+, fetchurl
 , autoreconfHook
-, db4
 , pkg-config
-, protobuf
+, util-linux
 , hexdump
+, autoSignDarwinBinariesHook
+, wrapQtAppsHook ? null
+, boost
+, gmp
+, libevent
+, miniupnpc
 , zeromq
-, withGui
+, zlib
+, db48
+, sqlite
+, qrencode
 , qtbase ? null
 , qttools ? null
-, wrapQtAppsHook ? null
+, python3
+, nixosTests
+, withGui
+, withWallet ? true
 }:
 
 with lib;
-
+let
+  version = "0.18.0";
+  desktop = fetchurl {
+    url = "https://raw.githubusercontent.com/vertcoin-project/packaging/${version}/debian/vertcoin-qt.desktop";
+    sha256 = "b0ee78ca7fd3938fca831f57a677eb8795a4fb7e28d250fbb6a572175c5e69d5";
+  };
+in
 stdenv.mkDerivation rec {
-  pname = "vertcoin";
-  version = "0.15.0.1";
-
-  name = pname + toString (optional (!withGui) "d") + "-" + version;
+  pname = if withGui then "vertcoin" else "vertcoind";
+  inherit version;
 
-  src = fetchFromGitHub {
-    owner = pname + "-project";
-    repo = pname + "-core";
-    rev = version;
-    sha256 = "09q7qicw52gv225hq6wlpsf4zr4hjc8miyim5cygi5nxxrlw7kd3";
+  src = fetchurl {
+    urls = [
+      "https://github.com/vertcoin-project/vertcoin-core/releases/download/${version}/vertcoin-${version}.tar.gz"
+    ];
+    sha256 = "32a3ab16c6680f43962ce4f62f8397f4d6111d4e589ae70d298b29526a62afc5";
   };
 
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    hexdump
-  ] ++ optionals withGui [
-    wrapQtAppsHook
-  ];
+  nativeBuildInputs =
+    [ autoreconfHook pkg-config ]
+    ++ optionals stdenv.isLinux [ util-linux ]
+    ++ optionals stdenv.isDarwin [ hexdump ]
+    ++ optionals (stdenv.isDarwin && stdenv.isAarch64) [ autoSignDarwinBinariesHook ]
+    ++ optionals withGui [ wrapQtAppsHook ];
 
-  buildInputs = [
-    openssl
-    boost
-    libevent
-    db4
-    zeromq
-  ] ++ optionals withGui [
-    qtbase
-    qttools
-    protobuf
-  ];
+  buildInputs = [ boost libevent gmp miniupnpc zeromq zlib ]
+    ++ optionals withWallet [ db48 sqlite ]
+    ++ optionals withGui [ qrencode qtbase qttools ];
 
-  enableParallelBuilding = true;
+  postInstall = optionalString withGui ''
+    install -Dm644 ${desktop} $out/share/applications/vertcoin-qt.desktop
+    substituteInPlace $out/share/applications/vertcoin-qt.desktop --replace "Icon=vertcoin128" "Icon=vertcoin"
+    install -Dm644 share/pixmaps/vertcoin256.png $out/share/pixmaps/vertcoin.png
+  '';
 
   configureFlags = [
-      "--with-boost-libdir=${boost.out}/lib"
+    "--with-boost-libdir=${boost.out}/lib"
+    "--disable-bench"
+    "--disable-tests"
+  ] ++ optionals (!withWallet) [
+    "--disable-wallet"
   ] ++ optionals withGui [
-      "--with-gui=qt5"
-      "--with-qt-bindir=${qtbase.dev}/bin:${qttools.dev}/bin"
+    "--with-gui=qt5"
+    "--with-qt-bindir=${qtbase.dev}/bin:${qttools.dev}/bin"
   ];
 
+  checkInputs = [ python3 ];
+
+  doCheck = true;
+
+  checkFlags =
+    [ "LC_ALL=en_US.UTF-8" ]
+    # QT_PLUGIN_PATH needs to be set when executing QT, which is needed when testing Bitcoin's GUI.
+    # See also https://github.com/NixOS/nixpkgs/issues/24256
+    ++ optional withGui "QT_PLUGIN_PATH=${qtbase}/${qtbase.qtPluginPrefix}";
+
+  enableParallelBuilding = true;
+
   meta = {
-    description = "A digital currency with mining decentralisation and ASIC resistance as a key focus";
-    homepage = "https://vertcoin.org/";
+    description = "Peer-to-peer electronic cash system";
+    longDescription = ''
+      Vertcoin is a free open source peer-to-peer electronic cash system that is
+      completely decentralized, without the need for a central server or trusted
+      parties. Users hold the crypto keys to their own money and transact directly
+      with each other, with the help of a P2P network to check for double-spending.
+    '';
+    homepage = "https://vertcoin.org/en/";
+    downloadPage = "https://github.com/vertcoin-project/vertcoin-core/releases/tag/${version}/";
+    changelog = "https://github.com/vertcoin-project/vertcoin-core/releases/tag/${version}/";
+    maintainers = with maintainers; [ vertion ];
     license = licenses.mit;
-    maintainers = [ maintainers.mmahut ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27e83d8d1e77..1e20fd267b91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30744,13 +30744,17 @@ with pkgs;
 
   tessera = callPackage ../applications/blockchains/tessera { };
 
-  vertcoin  = libsForQt514.callPackage ../applications/blockchains/vertcoin {
-    boost = boost165;
+  vertcoin  = libsForQt5.callPackage ../applications/blockchains/vertcoin {
+    boost = boost17x;
+    miniupnpc = miniupnpc_2;
     withGui = true;
+    inherit (darwin) autoSignDarwinBinariesHook;
   };
   vertcoind = callPackage ../applications/blockchains/vertcoin {
-    boost = boost165;
+    boost = boost17x;
+    miniupnpc = miniupnpc_2;
     withGui = false;
+    inherit (darwin) autoSignDarwinBinariesHook;
   };
 
   wasabiwallet = callPackage ../applications/blockchains/wasabiwallet { };
