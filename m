From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/32] man-db: use autoreconfHook;
Date: Mon, 18 Apr 2022 07:24:21 +0000
Message-ID: <169172.patch.fe7fb4b87fe1@nixpkgs.nixlore.dev>
In-Reply-To: <169172@nixpkgs.nixlore.dev>
References: <169172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169172/commits/fe7fb4b87fe1d3160b1dcb9ec70c2371ac2665a2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/man-db/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
index e5364ab4f576..ba6b99c4d9be 100644
--- a/pkgs/tools/misc/man-db/default.nix
+++ b/pkgs/tools/misc/man-db/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "doc" ];
   outputMan = "out"; # users will want `man man` to work
 
-  nativeBuildInputs = [ autoconf automake gettext groff libtool makeWrapper pkg-config zstd ];
+  nativeBuildInputs = [ autoreconfHook gettext groff libtool makeWrapper pkg-config zstd ];
   buildInputs = [ libpipeline db groff ]; # (Yes, 'groff' is both native and build input)
   checkInputs = [ libiconv /* for 'iconv' binary */ ];
 
@@ -52,9 +52,6 @@ stdenv.mkDerivation rec {
 
 
   preConfigure = ''
-    # need to recreate configure script due to substitutions in postPatch
-    ./bootstrap --gnulib-srcdir=${gnulib.src} --no-git
-
     # deal with autoconf 2.70 bug: https://lists.gnu.org/archive/html/bug-autoconf/2020-12/msg00036.html
     # can be removed once autoconf 2.71 is merged
     patch < ${./fix-configure.patch}
