From: "Jakub Janczak" <jakub.janczak@scrive.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mupdf: fixing styling
Date: Sun, 14 Mar 2021 09:40:55 +0000
Message-ID: <116295.patch.5c1a9d55afdc@nixpkgs.nixlore.dev>
In-Reply-To: <116295@nixpkgs.nixlore.dev>
References: <116295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116295/commits/5c1a9d55afdc1e4c883d8f2ee067cfe0fd5f06da
X-GitHub-Login: kubek2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mupdf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
index 8f4b28c4aca9..e8f059f072e1 100644
--- a/pkgs/applications/misc/mupdf/default.nix
+++ b/pkgs/applications/misc/mupdf/default.nix
@@ -52,7 +52,7 @@ in stdenv.mkDerivation rec {
   # Use shared libraries to decrease size
   buildFlags = [ "shared" ];
 
-  makeFlags = [ "prefix=$(out) USE_SYSTEM_LIBS=yes" ]
+  makeFlags = [ "prefix=$(out)" "USE_SYSTEM_LIBS=yes" ]
               ++ lib.optionals (!enableX11) [ "HAVE_X11=no" ]
               ++ lib.optionals (!enableGL) [ "HAVE_GLUT=no" ];
 
