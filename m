From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: pass 'withX' to dbus
Date: Fri, 25 Jun 2021 20:36:24 +0000
Message-ID: <128140.patch.ccc65cb35d42@nixpkgs.nixlore.dev>
In-Reply-To: <128140@nixpkgs.nixlore.dev>
References: <128140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128140/commits/ccc65cb35d42875e8da851d932080c732dec840e
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to get rid of x11 on my phone with nix-on-droid
---
 pkgs/applications/editors/emacs/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
index bcd55258a49d..cb2d29777e2f 100644
--- a/pkgs/applications/editors/emacs/generic.nix
+++ b/pkgs/applications/editors/emacs/generic.nix
@@ -106,7 +106,7 @@ let emacs = stdenv.mkDerivation (lib.optionalAttrs nativeComp {
 
   buildInputs =
     [ ncurses gconf libxml2 gnutls alsa-lib acl gpm gettext jansson harfbuzz.dev ]
-    ++ lib.optionals stdenv.isLinux [ dbus libselinux systemd ]
+    ++ lib.optionals stdenv.isLinux [ (dbus.override { x11Support = withX; }) libselinux systemd ]
     ++ lib.optionals withX
       [ xlibsWrapper libXaw Xaw3d libXpm libpng libjpeg giflib libtiff libXft
         gconf cairo ]
