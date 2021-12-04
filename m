From: "Luis-Hebendanz" <luis.nixos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init: imhex at 1.11.1; dropped rmount
Date: Sat, 04 Dec 2021 23:08:10 +0000
Message-ID: <148646.patch.baec7570ba9d@nixpkgs.nixlore.dev>
In-Reply-To: <148646@nixpkgs.nixlore.dev>
References: <148646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148646/commits/baec7570ba9ddea6fe119c64513c23b11aa2b5f5
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/rmount/default.nix | 32 ----------
 pkgs/tools/security/imhex/default.nix     | 77 +++++++++++++++++++++++
 pkgs/top-level/aliases.nix                |  1 +
 pkgs/top-level/all-packages.nix           |  4 +-
 4 files changed, 80 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/tools/filesystems/rmount/default.nix
 create mode 100644 pkgs/tools/security/imhex/default.nix

diff --git a/pkgs/tools/filesystems/rmount/default.nix b/pkgs/tools/filesystems/rmount/default.nix
deleted file mode 100644
index 1d8ced17aae0..000000000000
--- a/pkgs/tools/filesystems/rmount/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, nmap, jq, cifs-utils, sshfs, fetchFromGitHub, makeWrapper }:
-
-stdenv.mkDerivation rec {
-
-  pname   = "rmount";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    rev = "v${version}";
-    owner = "Luis-Hebendanz";
-    repo = "rmount";
-    sha256 = "0j1ayncw1nnmgna7vyx44vwinh4ah1b0l5y8agc7i4s8clbvy3h0";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    install -D ${src}/rmount.man  $out/share/man/man1/rmount.1
-    install -D ${src}/rmount.bash $out/bin/rmount
-    install -D ${src}/config.json $out/share/config.json
-
-    wrapProgram $out/bin/rmount --prefix PATH : ${lib.makeBinPath [ nmap jq cifs-utils sshfs ]}
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/Luis-Hebendanz/rmount";
-    description = "Remote mount utility which parses a json file";
-    license = licenses.mit;
-    maintainers = [ maintainers.luis ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/tools/security/imhex/default.nix b/pkgs/tools/security/imhex/default.nix
new file mode 100644
index 000000000000..52334508b36d
--- /dev/null
+++ b/pkgs/tools/security/imhex/default.nix
@@ -0,0 +1,77 @@
+{ lib
+, stdenv
+, cmake
+, fetchFromGitHub
+, mbedtls
+, gtk3
+, pkg-config
+, capstone
+, libGLU
+, glfw3
+, file
+, python3
+, curl
+, xlibsWrapper
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ImHex";
+  version = "1.11.1";
+
+  src = fetchFromGitHub {
+    fetchSubmodules = true;
+    owner = "WerWolv";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-3S6mQ/fmxT2m1oH/MRn+3egj+HPYzaZys82nZ3RcE1I=";
+  };
+
+  patterns_src = fetchFromGitHub {
+    owner = "WerWolv";
+    repo = "ImHex-Patterns";
+    rev = "47fc94928960397feba24dd687f9b1c803213b34";
+    sha256 = "sha256-bufoyXbqRS/hIOU03ACBfHdrATTnuW5R1IiNLF/B9t4=";
+  };
+
+  nativeBuildInputs = [ cmake python3 pkg-config xlibsWrapper ];
+
+  buildInputs = [
+    mbedtls
+    gtk3
+    capstone
+    libGLU
+    glfw3
+    file
+    curl
+  ];
+
+  cmakeFlags = ["-DCMAKE_BUILD_TYPE=Release"];
+
+  installPhase = ''
+    install -D imhex $out/bin/imhex
+    install -D plugins/builtin/builtin.hexplug $out/bin/plugins/builtin.hexplug
+    install -D plugins/libimhex/libimhex.so $out/lib/libimhex.so
+
+    cp -R ${patterns_src}/* $out/bin
+  '';
+
+  fixupPhase = ''
+    fixRpath() {
+      rpath=$(patchelf --print-rpath "$1" | sed 's/\/build\/source\/plugins\/libimhex:://g')
+      patchelf --set-rpath "$2:$rpath" "$1"
+    }
+    fixRpath $out/bin/plugins/builtin.hexplug  $out/lib
+    fixRpath $out/bin/imhex $out/lib
+  '';
+
+  hardeningDisable = [ "format" ];
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Hex Editor for Reverse Engineers, Programmers and people who value their retinas when working at 3 AM";
+    homepage = "https://github.com/WerWolv/ImHex";
+    license = with licenses; [ gpl2Only ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ luis ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 946326d1979d..5854fb7d1098 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -807,6 +807,7 @@ mapAliases ({
   runCommandNoCCLocal = runCommandLocal;
   runwayml = throw "runwayml is now a webapp"; # added 2021-04-17
   rustracerd = throw "rustracerd has been removed because it is broken and unmaintained"; # added 2021-10-19
+  rmount = throw "rmnount has been removed because it's unmantained and broken"; # added 2021-12-5
   rxvt_unicode-with-plugins = rxvt-unicode; # added 2020-02-02
   rxvt_unicode = rxvt-unicode-unwrapped; # added 2020-02-02
   subversion19 = throw "subversion19 has been removed as it has reached its end of life"; # added 2021-03-31
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a226e7cc346..de7dd1eec4ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26014,6 +26014,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  imhex = callPackage ../tools/security/imhex {};
+
   image-roll = callPackage ../applications/graphics/image-roll { };
 
   imagej = callPackage ../applications/graphics/imagej { };
@@ -32906,8 +32908,6 @@ with pkgs;
 
   rmfuse = callPackage ../tools/filesystems/rmfuse {};
 
-  rmount = callPackage ../tools/filesystems/rmount {};
-
   romdirfs = callPackage ../tools/filesystems/romdirfs {
     stdenv = gccStdenv;
   };
