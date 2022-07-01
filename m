From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] texinfo4: use recent config.guess script
Date: Fri, 01 Jul 2022 21:12:01 +0000
Message-ID: <179844.patch.e9d95b522362@nixpkgs.nixlore.dev>
In-Reply-To: <179844@nixpkgs.nixlore.dev>
References: <179844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179844/commits/e9d95b52236204d6742c510f20e664b7064f63d8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/texinfo/4.13a.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/texinfo/4.13a.nix b/pkgs/development/tools/misc/texinfo/4.13a.nix
index b8da38ace6fb..2f753e5113ed 100644
--- a/pkgs/development/tools/misc/texinfo/4.13a.nix
+++ b/pkgs/development/tools/misc/texinfo/4.13a.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, texinfo, ncurses, xz }:
+{ stdenv, fetchurl, texinfo, ncurses, xz, autoconf }:
 
 stdenv.mkDerivation rec {
   pname = "texinfo";
@@ -9,6 +9,18 @@ stdenv.mkDerivation rec {
     sha256 = "1rf9ckpqwixj65bw469i634897xwlgkm5i9g2hv3avl6mv7b0a3d";
   };
 
+  autoconfSrc = autoconf.src;
+
+  # We need texinfo4 to build documentation of GNU m4, and version of
+  # config.guess bundled in texinfo4 is too old to recognize some CI
+  # platforms (see #172225).
+  #
+  # Using autoreconfHook results in infinity recursion.
+  postPatch = ''
+    tar xf $autoconfSrc
+    cp -v ./autoconf-*/build-aux/config.guess ./build-aux/config.guess
+  '';
+
   buildInputs = [ ncurses ];
   nativeBuildInputs = [ xz ];
 
