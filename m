From: "Lux" <lux@lux.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanosaur,nanosaur2,otto-matic: namespace data dir
Date: Tue, 25 Apr 2023 20:21:15 +0000
Message-ID: <228189.patch.cf72ca0e0e3d@nixpkgs.nixlore.dev>
In-Reply-To: <228189@nixpkgs.nixlore.dev>
References: <228189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228189/commits/cf72ca0e0e3d74525ec30ca285f977a6be384f0e
X-GitHub-Login: luxzeitlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nanosaur/default.nix   | 6 ++++--
 pkgs/games/nanosaur2/default.nix  | 6 ++++--
 pkgs/games/otto-matic/default.nix | 6 ++++--
 3 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/nanosaur/default.nix b/pkgs/games/nanosaur/default.nix
index 45f695edf9f7..5460d3d87e02 100644
--- a/pkgs/games/nanosaur/default.nix
+++ b/pkgs/games/nanosaur/default.nix
@@ -25,8 +25,10 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     mkdir -p "$out/bin"
-    mv Nanosaur Data ReadMe.txt "$out/"
-    makeWrapper $out/Nanosaur $out/bin/Nanosaur --chdir "$out"
+    mkdir -p "$out/share/Nanosaur"
+    mv Data ReadMe.txt "$out/share/Nanosaur/"
+    install -Dm755 {.,$out/bin}/Nanosaur
+    wrapProgram $out/bin/Nanosaur --chdir "$out/share/Nanosaur"
     install -Dm644 $src/packaging/nanosaur.desktop $out/share/applications/nanosaur.desktop
     install -Dm644 $src/packaging/nanosaur-desktopicon.png $out/share/pixmaps/nanosaur-desktopicon.png
     runHook postInstall
diff --git a/pkgs/games/nanosaur2/default.nix b/pkgs/games/nanosaur2/default.nix
index 28ea13ebff3c..423d40e71c6c 100644
--- a/pkgs/games/nanosaur2/default.nix
+++ b/pkgs/games/nanosaur2/default.nix
@@ -25,8 +25,10 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
     mkdir -p "$out/bin"
-    mv Nanosaur2 Data ReadMe.txt "$out/"
-    makeWrapper $out/Nanosaur2 $out/bin/Nanosaur2 --chdir "$out"
+    mkdir -p "$out/share/Nanosaur2"
+    mv Data ReadMe.txt "$out/share/Nanosaur2/"
+    install -Dm755 {.,$out/bin}/Nanosaur2
+    wrapProgram $out/bin/Nanosaur2 --chdir "$out/share/Nanosaur2"
     install -Dm644 $src/packaging/nanosaur2.desktop $out/share/applications/nanosaur2.desktop
     install -Dm644 $src/packaging/nanosaur2-desktopicon.png $out/share/pixmaps/nanosaur2-desktopicon.png
     runHook postInstall
diff --git a/pkgs/games/otto-matic/default.nix b/pkgs/games/otto-matic/default.nix
index 7f066b743af6..800b97b2b86e 100644
--- a/pkgs/games/otto-matic/default.nix
+++ b/pkgs/games/otto-matic/default.nix
@@ -27,8 +27,10 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     mkdir -p "$out/bin"
-    mv OttoMatic Data ReadMe.txt "$out/"
-    makeWrapper $out/OttoMatic $out/bin/OttoMatic --chdir "$out"
+    mkdir -p "$out/share/OttoMatic"
+    mv Data ReadMe.txt "$out/share/OttoMatic/"
+    install -Dm755 {.,$out/bin}/OttoMatic
+    wrapProgram $out/bin/OttoMatic --chdir "$out/share/OttoMatic"
     install -Dm644 $src/packaging/io.jor.ottomatic.desktop $out/share/applications/io.jor.ottomatic.desktop
     install -Dm644 $src/packaging/io.jor.ottomatic.png $out/share/pixmaps/io.jor.ottomatic.png
     runHook postInstall
