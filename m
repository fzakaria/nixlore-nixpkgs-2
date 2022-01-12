From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] craftos-pc
Date: Wed, 12 Jan 2022 01:10:52 +0000
Message-ID: <154691.patch.cce56433a3b4@nixpkgs.nixlore.dev>
In-Reply-To: <154691@nixpkgs.nixlore.dev>
References: <154691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154691/commits/cce56433a3b4122a9086915419bc3a58cf56e2f5
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/craftos-pc/default.nix | 31 +++++++++++-----------
 pkgs/top-level/all-packages.nix            |  2 +-
 2 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/misc/emulators/craftos-pc/default.nix b/pkgs/misc/emulators/craftos-pc/default.nix
index ec8e5d07226a..e65f63cd2bbe 100644
--- a/pkgs/misc/emulators/craftos-pc/default.nix
+++ b/pkgs/misc/emulators/craftos-pc/default.nix
@@ -1,33 +1,34 @@
 { lib, stdenv, fetchFromGitHub, poco, openssl, SDL2, SDL2_mixer, ncurses, libpng
-, libharu, ApplicationServices, pngpp, libX11, Cocoa, xlibsWrapper }:
+, libharu, ApplicationServices, pngpp, libX11, Cocoa, xlibsWrapper, Carbon }:
 
-let
-  craftos2-lua = fetchFromGitHub {
-    owner = "MCJack123";
-    repo = "craftos2-lua";
-    rev = "v2.6";
-    sha256 = "sha256-82PAxwt50zGLul/HJ9Z1KUFd83F7hPVO8J70tdzYHy4=";
-  };
-in
+# let
+
+#   craftos2-lua = fetchFromGitHub {
+#     owner = "MCJack123";
+#     repo = "craftos2-lua";
+#     rev = "v${version}";
+#     sha256 = "sha256-82PAxwt00zGLul/HJ9Z1KUFd83F7hPVO8J70tdzYHy4=";
+#   };
+# in
 
 stdenv.mkDerivation rec {
   pname = "craftos-pc";
-  version = "2.6";
+  version = "2.6.4";
 
   src = fetchFromGitHub {
     owner = "MCJack123";
     repo = "craftos2";
     rev = "v${version}";
-    sha256 = "sha256-x3SBZwpgcTUOCJBck+dkPmN94T3xoRPIo3c5EYIZ8iQ=";
+    sha256 = "sha256-VICaTvDcZ29OwfHq+ubt4yASo3aj6QSE4XSzJAQlDuc=";
+    fetchSubmodules = true;
   };
 
+  
   buildInputs = [ poco openssl SDL2 SDL2_mixer ncurses libpng libharu pngpp libX11 xlibsWrapper ]
-     ++ lib.optionals stdenv.isDarwin [ ApplicationServices Cocoa ];
+     ++ lib.optionals stdenv.isDarwin [ ApplicationServices Cocoa Carbon ];
 
   preBuild = ''
-    cp -R ${craftos2-lua}/* ./craftos2-lua/
-    chmod -R u+w ./craftos2-lua
-    make -C craftos2-lua ${if stdenv.isLinux then "linux" else "macosx"}
+    make -j $NIX_BUILD_CORES -C craftos2-lua ${if stdenv.isLinux then "linux" else "macosx${lib.optionalString stdenv.isAarch64 "-arm"}"}
   '';
 
   installPhase = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac7aae12fcae..7b099d15fe09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2464,7 +2464,7 @@ with pkgs;
   };
 
   craftos-pc = callPackage ../misc/emulators/craftos-pc {
-    inherit (darwin.apple_sdk.frameworks) ApplicationServices Cocoa;
+    inherit (darwin.apple_sdk.frameworks) ApplicationServices Cocoa Carbon;
   };
 
   gcdemu = callPackage ../misc/emulators/cdemu/gui.nix { };
