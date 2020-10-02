From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsecurelock: Add missing libraries
Date: Fri, 02 Oct 2020 23:59:48 +0000
Message-ID: <99428.patch.89582568333b@nixpkgs.nixlore.dev>
In-Reply-To: <99428@nixpkgs.nixlore.dev>
References: <99428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99428/commits/89582568333b9ca7d76d637b60eb60cddac3ebdd
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `configure.ac` from xsecurelock:

- The XFixes extension is used to work around possible weird leftover state
from compositors.
- This extension (Xxf86misc) doesn't really exist anymore, but served to
counteract the (also no longer existing) AllowClosedownGrabs and similar X
server settings.
---
 pkgs/tools/X11/xsecurelock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/xsecurelock/default.nix b/pkgs/tools/X11/xsecurelock/default.nix
index 99d695df2674..cea3880d349a 100644
--- a/pkgs/tools/X11/xsecurelock/default.nix
+++ b/pkgs/tools/X11/xsecurelock/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
-, libX11, libXcomposite, libXft, libXmu, libXrandr, libXext, libXScrnSaver
+, libX11, libXcomposite, libXft, libXmu, libXrandr, libXext, libXScrnSaver, libXfixes, libXxf86misc
 , pam, apacheHttpd, pamtester, xscreensaver }:
 
 stdenv.mkDerivation rec {
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     autoreconfHook pkgconfig
   ];
   buildInputs = [
-    libX11 libXcomposite libXft libXmu libXrandr libXext libXScrnSaver
+    libX11 libXcomposite libXft libXmu libXrandr libXext libXScrnSaver libXfixes libXxf86misc
     pam apacheHttpd pamtester
   ];
 
