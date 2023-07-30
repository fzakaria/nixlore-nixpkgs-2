From: "Beto Dealmeida" <roberto@dealmeida.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] argotlunar: init at 2.1.0
Date: Sun, 30 Jul 2023 20:32:30 +0000
Message-ID: <246251.patch.9bde3f086433@nixpkgs.nixlore.dev>
In-Reply-To: <246251@nixpkgs.nixlore.dev>
References: <246251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246251/commits/9bde3f0864336d230b7a1d03f9b015c62d6c3fed
X-GitHub-Login: betodealmeida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../applications/audio/argotlunar/default.nix | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/applications/audio/argotlunar/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f8b83f13e89f..15e196cc4c81 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2158,6 +2158,12 @@
     githubId = 7346933;
     name = "betaboon";
   };
+  betodealmeida = {
+    email = "roberto@dealmeida.net";
+    github = "betodealmeida";
+    githubId = 1534870;
+    name = "Beto Dealmeida";
+  };
   bew = {
     email = "benoit.dechezelles@gmail.com";
     github = "bew";
diff --git a/pkgs/applications/audio/argotlunar/default.nix b/pkgs/applications/audio/argotlunar/default.nix
new file mode 100644
index 000000000000..ab6305487db0
--- /dev/null
+++ b/pkgs/applications/audio/argotlunar/default.nix
@@ -0,0 +1,48 @@
+ { pkgs } :
+
+pkgs.stdenv.mkDerivation rec {
+  pname = "argotlunar";
+  version = "2.1.0";
+
+  src = pkgs.fetchgit {
+    url = "https://github.com/mourednik/argotlunar";
+    rev = "1527d5dd753a7af32600ac677337469bbf1d40cd";
+    sha256 = "sha256-U20ZUFrck/Y3GwqEnPZewnUN1YIFucgNsJJTMtWY3wE=";
+  };
+
+  buildInputs = [
+    pkgs.alsa-lib
+    pkgs.freetype
+    pkgs.curl
+    pkgs.pkg-config
+    pkgs.cmake
+    pkgs.xorg.libX11
+    pkgs.xorg.libXrandr
+    pkgs.xorg.libXinerama
+    pkgs.xorg.libxshmfence
+    pkgs.xorg.libXext
+    pkgs.xorg.libXcursor
+  ];
+
+  configurePhase = ''
+    export HOME=$TMPDIR
+    cmake . -B cmake-build
+  '';
+
+  buildPhase = ''
+    cmake --build cmake-build --target all
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib/vst3
+    mv /build/.vst3/Argotlunar.vst3 $out/lib/vst3/
+  '';
+
+  meta = with pkgs.lib; {
+    homepage = "https://mourednik.github.io/argotlunar/";
+    description = "A tool for creating surreal transformations of audio streams";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ betodealmeida ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index faec8b71c97f..37f7b043bd61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30059,6 +30059,8 @@ with pkgs;
 
   argo-rollouts = callPackage ../applications/networking/cluster/argo-rollouts { };
 
+  argotlunar = callPackage ../applications/audio/argotlunar { };
+
   arianna = libsForQt5.callPackage ../applications/misc/arianna { };
 
   ario = callPackage ../applications/audio/ario { };
