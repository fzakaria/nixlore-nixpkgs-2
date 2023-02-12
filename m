From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] 2048-cli: 0.9.1 -> unstable-2019-12-10
Date: Sun, 12 Feb 2023 21:14:58 +0000
Message-ID: <216062.patch.e7b94c6e8eac@nixpkgs.nixlore.dev>
In-Reply-To: <216062@nixpkgs.nixlore.dev>
References: <216062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216062/commits/e7b94c6e8eac330468d82b9c174c55635ece16d8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/2048-cli/default.nix | 25 +++++++++++--------------
 pkgs/top-level/all-packages.nix |  5 ++---
 2 files changed, 13 insertions(+), 17 deletions(-)

diff --git a/pkgs/games/2048-cli/default.nix b/pkgs/games/2048-cli/default.nix
index dc428f53a6ad..947973c0fb31 100644
--- a/pkgs/games/2048-cli/default.nix
+++ b/pkgs/games/2048-cli/default.nix
@@ -1,24 +1,22 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, SDL2
-, SDL2_ttf
+, gettext
 , installShellFiles
 , ncurses
-, pkg-config
 , ui ? "terminal"
 }:
 
-assert lib.elem ui [ "terminal" "curses" "sdl" ];
+assert lib.elem ui [ "terminal" "curses" ];
 stdenv.mkDerivation (self: {
   pname = "2048-cli";
-  version = "0.9.1";
+  version = "unstable-2019-12-10";
 
   src = fetchFromGitHub {
     owner = "tiehuis";
     repo = "2048-cli";
-    rev = "v${self.version}";
-    hash = "sha256-pLOrUilIrA+wo3iePhSXSK1UhbcjKyAx4SpKcC0I2yY=";
+    rev = "67439255df7d4f70209ca628d65128cd41d33e8d";
+    hash = "sha256-U7g2wCZgR7Lp/69ktQIZZ1cScll2baCequemTl3Mc3I=";
   };
 
   postPatch = ''
@@ -28,16 +26,16 @@ stdenv.mkDerivation (self: {
 
   nativeBuildInputs = [
     installShellFiles
-    pkg-config
   ];
 
-  buildInputs =
-    (lib.optional (ui == "curses") ncurses)
-    ++ (lib.optionals (ui == "sdl") [ SDL2 SDL2_ttf ]);
+  buildInputs = [
+    gettext
+  ]
+  ++ (lib.optional (ui == "curses") ncurses);
 
   dontConfigure = true;
 
-  NIX_CFLAGS_COMPILE = lib.optionalString (ui == "sdl") "-I${SDL2_ttf}/include/SDL2";
+  NIX_CFLAGS_COMPILE="-I${lib.getDev gettext}/share/gettext/";
 
   makeFlags = [
     "CC=${stdenv.cc.targetPrefix}cc"
@@ -48,7 +46,7 @@ stdenv.mkDerivation (self: {
     runHook preInstall
 
     install -Dm755 -t $out/bin 2048
-    installManPage man/2048.1
+    installManPage man/2048.6
 
     runHook postInstall
   '';
@@ -59,6 +57,5 @@ stdenv.mkDerivation (self: {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.AndersonTorres ];
     platforms = lib.platforms.unix;
-    broken = (ui == "sdl"); # segmentation fault
   };
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d46cc26d5d6..1032aa273c79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34735,13 +34735,12 @@ with pkgs;
 
   _1oom = callPackage ../games/1oom { };
 
-  _2048-in-terminal = callPackage ../games/2048-in-terminal { };
-
   _2048-cli = _2048-cli-terminal;
   _2048-cli-curses = callPackage ../games/2048-cli { ui = "curses"; };
-  _2048-cli-sdl = callPackage ../games/2048-cli { ui = "sdl"; };
   _2048-cli-terminal = callPackage ../games/2048-cli { ui = "terminal"; };
 
+  _2048-in-terminal = callPackage ../games/2048-in-terminal { };
+
   _20kly = callPackage ../games/20kly { };
 
   _90secondportraits = callPackage ../games/90secondportraits { love = love_0_10; };
