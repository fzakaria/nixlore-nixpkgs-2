From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/36] feedbackd: removed cmake
Date: Sun, 24 May 2020 10:51:46 +0000
Message-ID: <88767.patch.aaf39f9f519b@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/aaf39f9f519b04feee0247170a97be7d193127cd
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/feedbackd/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
index 575b50bcae99..27af14ed337e 100644
--- a/pkgs/applications/misc/feedbackd/default.nix
+++ b/pkgs/applications/misc/feedbackd/default.nix
@@ -26,7 +26,6 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    cmake
     meson
     ninja
     pkg-config
@@ -42,10 +41,6 @@ stdenv.mkDerivation rec {
     gobject-introspection
   ];
 
-  configurePhase = "meson build --prefix=$out";
-  buildPhase = "ninja -C build";
-  installPhase = "ninja -C build install";
-
   meta = with stdenv.lib; {
     description = "A daemon to provide haptic (and later more) feedback on events";
     homepage = "https://source.puri.sm/Librem5/feedbackd";
