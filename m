From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] add some small dependencies
Date: Thu, 05 Aug 2021 20:21:45 +0000
Message-ID: <132819.patch.1e2876c75d00@nixpkgs.nixlore.dev>
In-Reply-To: <132819@nixpkgs.nixlore.dev>
References: <132819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132819/commits/1e2876c75d001d8c2172968d7086d4d0c65e8968
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/fragments/default.nix      |  6 ++++
 pkgs/development/libraries/dht/default.nix    | 35 +++++++++++++++++++
 pkgs/development/libraries/libutp/default.nix | 30 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 4 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/libraries/dht/default.nix
 create mode 100644 pkgs/development/libraries/libutp/default.nix

diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
index 1c7c22be9c75..7895ac0e6c91 100644
--- a/pkgs/applications/networking/p2p/fragments/default.nix
+++ b/pkgs/applications/networking/p2p/fragments/default.nix
@@ -20,6 +20,9 @@
 , gtk3
 , libhandy
 , libutp
+, miniupnpc
+, dht
+, libnatpmp
 , hicolor-icon-theme
 , libtransmission
 , libb64
@@ -62,6 +65,9 @@ stdenv.mkDerivation rec {
     libgee
     libhandy
     libutp
+    miniupnpc
+    dht
+    libnatpmp
     openssl
     zlib
     libtransmission
diff --git a/pkgs/development/libraries/dht/default.nix b/pkgs/development/libraries/dht/default.nix
new file mode 100644
index 000000000000..096a79737f16
--- /dev/null
+++ b/pkgs/development/libraries/dht/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, cmake
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dht";
+  version = "unstable-2020-12-27";
+
+  src = fetchFromGitHub {
+    owner = "transmission";
+    repo = pname;
+    rev = "80024e5be80a301a84cbd735744790147f8b67f4";
+    sha256 = "1yjhkp13bwchl1b8ppqsrn1hs1jr2yry9sgppvl4c6k9sqmqrci3";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  #installPhase = ''
+  #  mkdir -p $out/lib $out/include/dht
+  #  cp dht.a dht.so $out/lib/
+  #  cp *.h $out/include/dht/
+  #'';
+
+  meta = with lib; {
+    description = " BitTorrent DHT library ";
+    homepage = "https://github.com/transmission/dht";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.onny ];
+  };
+}
diff --git a/pkgs/development/libraries/libutp/default.nix b/pkgs/development/libraries/libutp/default.nix
new file mode 100644
index 000000000000..25cae35dd2c5
--- /dev/null
+++ b/pkgs/development/libraries/libutp/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libutp";
+  version = "unstable-2018-05-15";
+
+  src = fetchFromGitHub {
+    owner = "bittorrent";
+    repo = pname;
+    rev = "2b364cbb0650bdab64a5de2abb4518f9f228ec44";
+    sha256 = "0yaiqksimnhwh14kmsq4kcyq6662b4ask36ni6p5n14dbyq1h2s6";
+  };
+
+  installPhase = ''
+    mkdir -p $out/lib $out/include/libutp
+    cp libutp.a libutp.so $out/lib/
+    cp *.h $out/include/libutp/
+  '';
+
+  meta = with lib; {
+    description = "uTorrent Transport Protocol library";
+    homepage = "https://github.com/bittorrent/libutp";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.onny ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c89921a3ae63..683e627d925c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15134,6 +15134,8 @@ in
 
   dhex = callPackage ../applications/editors/dhex { };
 
+  dht = callPackage ../development/libraries/dht { };
+
   double-conversion = callPackage ../development/libraries/double-conversion { };
 
   dclib = callPackage ../development/libraries/dclib { };
@@ -17391,6 +17393,8 @@ in
 
   libutempter = callPackage ../development/libraries/libutempter { };
 
+  libutp = callPackage ../development/libraries/libutp { };
+
   libuldaq = callPackage ../development/libraries/libuldaq { };
 
   libunwind =
