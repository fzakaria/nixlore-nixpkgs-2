From: "Scott Hamilton" <sgn.hamilton@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi: NixOS drun desktop entry paths fixed
Date: Sat, 04 Jul 2020 12:12:10 +0000
Message-ID: <92264.patch.87938f8a85b0@nixpkgs.nixlore.dev>
In-Reply-To: <92264@nixpkgs.nixlore.dev>
References: <92264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92264/commits/87938f8a85b01212476acf061ad51a70fdc7cb26
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
index bce4b297cda6..048c355e0930 100644
--- a/pkgs/applications/misc/rofi/default.nix
+++ b/pkgs/applications/misc/rofi/default.nix
@@ -19,6 +19,7 @@
 , flex
 , librsvg
 , check
+, makeWrapper
 }:
 
 stdenv.mkDerivation rec {
@@ -39,7 +40,7 @@ stdenv.mkDerivation rec {
     sed -i 's/~root/~nobody/g' test/helper-expand.c
   '';
 
-  nativeBuildInputs = [ meson ninja pkg-config ];
+  nativeBuildInputs = [ meson ninja pkg-config makeWrapper ];
   buildInputs = [
     libxkbcommon
     pango
@@ -58,13 +59,18 @@ stdenv.mkDerivation rec {
     which
   ];
 
+  postInstall = ''
+    wrapProgram $out/bin/rofi \
+      --run 'export XDG_DATA_DIRS="$(sed "s| |/share:|g" < <(echo $NIX_PROFILES))/share:$XDG_DATA_DIRS"'
+  '';
+
   doCheck = false;
 
   meta = with lib; {
     description = "Window switcher, run dialog and dmenu replacement";
     homepage = "https://github.com/davatorium/rofi";
     license = licenses.mit;
-    maintainers = with maintainers; [ bew ];
+    maintainers = with maintainers; [ bew shamilton ];
     platforms = with platforms; linux;
   };
 }
