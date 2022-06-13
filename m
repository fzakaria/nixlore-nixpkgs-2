From: "Ethin Probst" <harlydavidsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] gnatboot: sort dependencies and remove unnecessary build inputs
Date: Mon, 13 Jun 2022 23:00:37 +0000
Message-ID: <177579.patch.9876604e1bd1@nixpkgs.nixlore.dev>
In-Reply-To: <177579@nixpkgs.nixlore.dev>
References: <177579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177579/commits/9876604e1bd10e4ec5aac4056fd5ec2fe57b00c8
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethin Probst <harlydavidsen@gmail.com>
---
 .../compilers/gnatboot/default.nix            | 64 ++-----------------
 1 file changed, 5 insertions(+), 59 deletions(-)

diff --git a/pkgs/development/compilers/gnatboot/default.nix b/pkgs/development/compilers/gnatboot/default.nix
index a319dd660ba7..dd27a8dd530c 100644
--- a/pkgs/development/compilers/gnatboot/default.nix
+++ b/pkgs/development/compilers/gnatboot/default.nix
@@ -11,76 +11,22 @@ stdenv.mkDerivation rec {
     hash = "sha256-8fMBJp6igH+Md5jE4LMubDmC4GLt4A+bZG/Xcz2LAJQ=";
   };
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    lzma
-    ncurses5
-    readline
-    gmp
-    mpfr
-    expat
-    libipt
-    zlib
-    dejagnu
-    sourceHighlight
-    python3
-    elfutils
-    guile
-    glibc
-  ];
-
   propagatedNativeBuildInputs = [
     autoPatchelfHook
-    lzma
-    ncurses5
-    readline
-    gmp
-    mpfr
-    expat
-    libipt
-    zlib
     dejagnu
-    sourceHighlight
-    python3
     elfutils
-    guile
+    expat
     glibc
-  ];
-
-  buildInputs = [
-    autoPatchelfHook
-    lzma
-    ncurses5
-    readline
     gmp
-    mpfr
-    expat
-    libipt
-    zlib
-    dejagnu
-    sourceHighlight
-    python3
-    elfutils
     guile
-    glibc
-  ];
-
-  propagatedBuildInputs = [
-    autoPatchelfHook
+    libipt
     lzma
+    mpfr
     ncurses5
+    python3
     readline
-    gmp
-    mpfr
-    expat
-    libipt
-    zlib
-    dejagnu
     sourceHighlight
-    python3
-    elfutils
-    guile
-    glibc
+    zlib
   ];
 
   installPhase = ''
