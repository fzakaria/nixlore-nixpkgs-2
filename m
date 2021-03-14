From: "Jakub Janczak" <jakub.janczak@scrive.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mupdf: fixing the compilation flags for X11 and GL
Date: Sun, 14 Mar 2021 09:40:53 +0000
Message-ID: <116295.patch.067fa1892c40@nixpkgs.nixlore.dev>
In-Reply-To: <116295@nixpkgs.nixlore.dev>
References: <116295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116295/commits/067fa1892c4079cb4dc0fd6e0aa26732a626caf8
X-GitHub-Login: kubek2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually disabling X11 and GLUT support when those are disabled for the
build
---
 pkgs/applications/misc/mupdf/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
index 653a04742f29..f8511fa9a4c0 100644
--- a/pkgs/applications/misc/mupdf/default.nix
+++ b/pkgs/applications/misc/mupdf/default.nix
@@ -52,7 +52,10 @@ in stdenv.mkDerivation rec {
   # Use shared libraries to decrease size
   buildFlags = [ "shared" ];
 
-  makeFlags = [ "prefix=$(out) USE_SYSTEM_LIBS=yes" ];
+  makeFlags = [ "prefix=$(out) USE_SYSTEM_LIBS=yes" ]
+              ++ lib.optionals (!enableX11) [ "HAVE_X11=no" ]
+              ++ lib.optionals (!enableGL) [ "HAVE_GLUT=no" ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ freetype harfbuzz openjpeg jbig2dec libjpeg gumbo ]
                 ++ lib.optionals enableX11 [ libX11 libXext libXi libXrandr ]
