From: "Julius Marozas" <marozas.julius@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove postConfigure phase
Date: Thu, 27 Oct 2022 11:30:11 +0000
Message-ID: <198052.patch.0d14085799d4@nixpkgs.nixlore.dev>
In-Reply-To: <198052@nixpkgs.nixlore.dev>
References: <198052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198052/commits/0d14085799d441f82dae45ee28db13e629e85c97
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cava/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/applications/audio/cava/default.nix b/pkgs/applications/audio/cava/default.nix
index 41a0fe2449a7..ffb1b99fd8c7 100644
--- a/pkgs/applications/audio/cava/default.nix
+++ b/pkgs/applications/audio/cava/default.nix
@@ -22,13 +22,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  postConfigure = ''
-    substituteInPlace Makefile.am \
-      --replace "-L/usr/local/lib -Wl,-rpath /usr/local/lib" ""
-    substituteInPlace configure.ac \
-      --replace "/usr/share/consolefonts" "$out/share/consolefonts"
-  '';
-
   meta = with lib; {
     description = "Console-based Audio Visualizer for Alsa";
     homepage = "https://github.com/karlstav/cava";
