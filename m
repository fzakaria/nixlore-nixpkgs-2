From: "Bryan Gardiner" <bog@khumba.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bzflag: install desktop file and icon; enable parallel building
Date: Thu, 11 Feb 2021 05:12:44 +0000
Message-ID: <112719.patch.753be2148557@nixpkgs.nixlore.dev>
In-Reply-To: <112719@nixpkgs.nixlore.dev>
References: <112719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112719/commits/753be21485579c942b7bce79e2bcd1f36da12695
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/bzflag/bzflag-2.4.20-desktop-file.patch | 12 ++++++++++++
 pkgs/games/bzflag/default.nix                      | 10 ++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/games/bzflag/bzflag-2.4.20-desktop-file.patch

diff --git a/pkgs/games/bzflag/bzflag-2.4.20-desktop-file.patch b/pkgs/games/bzflag/bzflag-2.4.20-desktop-file.patch
new file mode 100644
index 000000000000..452395e27c33
--- /dev/null
+++ b/pkgs/games/bzflag/bzflag-2.4.20-desktop-file.patch
@@ -0,0 +1,12 @@
+diff -ru bzflag-2.4.20/data/bzflag.desktop bzflag-2.4.20.b/data/bzflag.desktop
+--- bzflag-2.4.20/data/bzflag.desktop	2019-03-03 11:34:43.000000000 -0800
++++ bzflag-2.4.20.b/data/bzflag.desktop	2021-03-20 21:51:13.722381294 -0700
+@@ -3,7 +3,7 @@
+ GenericName=Tank Battle Game
+ Comment=Battle enemy tanks
+ Keywords=capture;flag;tank;game;multiplayer;network;
+-Exec=/usr/games/bzflag
++Exec=bzflag
+ Icon=bzflag-48x48
+ Type=Application
+ Categories=Game;ActionGame;
diff --git a/pkgs/games/bzflag/default.nix b/pkgs/games/bzflag/default.nix
index 35a481fb2f42..f39ef5953fd8 100644
--- a/pkgs/games/bzflag/default.nix
+++ b/pkgs/games/bzflag/default.nix
@@ -11,10 +11,20 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-nmRlMwK2V72LX5b+EVCp/4Ch1Tptfoo1E4xrGwIAak0=";
   };
 
+  patches = [ ./bzflag-2.4.20-desktop-file.patch ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ curl SDL2 libGLU libGL glew ncurses c-ares ]
     ++ lib.optionals stdenv.isDarwin [ Carbon CoreServices ];
 
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    mkdir -p $out/share/{applications,pixmaps}
+    ln -st $out/share/applications $out/share/bzflag/bzflag.desktop
+    ln -st $out/share/pixmaps $out/share/bzflag/bzflag-48x48.png
+  '';
+
   meta = with lib; {
     description = "Multiplayer 3D Tank game";
     homepage = "https://bzflag.org/";
