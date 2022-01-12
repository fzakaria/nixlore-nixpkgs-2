From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] craftos2-lua
Date: Wed, 12 Jan 2022 01:10:51 +0000
Message-ID: <154691.patch.f293ad9eecdf@nixpkgs.nixlore.dev>
In-Reply-To: <154691@nixpkgs.nixlore.dev>
References: <154691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154691/commits/f293ad9eecdfca4dc9b536381cfae8af3bf174fb
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/craftos-pc/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/craftos-pc/default.nix b/pkgs/misc/emulators/craftos-pc/default.nix
index 82aa9c85ca68..ec8e5d07226a 100644
--- a/pkgs/misc/emulators/craftos-pc/default.nix
+++ b/pkgs/misc/emulators/craftos-pc/default.nix
@@ -1,6 +1,15 @@
 { lib, stdenv, fetchFromGitHub, poco, openssl, SDL2, SDL2_mixer, ncurses, libpng
 , libharu, ApplicationServices, pngpp, libX11, Cocoa, xlibsWrapper }:
 
+let
+  craftos2-lua = fetchFromGitHub {
+    owner = "MCJack123";
+    repo = "craftos2-lua";
+    rev = "v2.6";
+    sha256 = "sha256-82PAxwt50zGLul/HJ9Z1KUFd83F7hPVO8J70tdzYHy4=";
+  };
+in
+
 stdenv.mkDerivation rec {
   pname = "craftos-pc";
   version = "2.6";
@@ -9,14 +18,15 @@ stdenv.mkDerivation rec {
     owner = "MCJack123";
     repo = "craftos2";
     rev = "v${version}";
-    sha256 = "sha256-ml3RkZb4YGNGyJJkHW3wLRp1Rzpeb0tEJ0jS1Rmmzns=";
-    fetchSubmodules = true;
+    sha256 = "sha256-x3SBZwpgcTUOCJBck+dkPmN94T3xoRPIo3c5EYIZ8iQ=";
   };
 
   buildInputs = [ poco openssl SDL2 SDL2_mixer ncurses libpng libharu pngpp libX11 xlibsWrapper ]
      ++ lib.optionals stdenv.isDarwin [ ApplicationServices Cocoa ];
 
   preBuild = ''
+    cp -R ${craftos2-lua}/* ./craftos2-lua/
+    chmod -R u+w ./craftos2-lua
     make -C craftos2-lua ${if stdenv.isLinux then "linux" else "macosx"}
   '';
 
