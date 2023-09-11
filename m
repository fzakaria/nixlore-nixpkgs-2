From: "ash lea" <example@thisismyactual.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] libvisual: 0.4.1 -> 0.4.2
Date: Mon, 11 Sep 2023 23:41:35 +0000
Message-ID: <254641.patch.5274fb39da6a@nixpkgs.nixlore.dev>
In-Reply-To: <254641@nixpkgs.nixlore.dev>
References: <254641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254641/commits/5274fb39da6a2086c9971d79178312d06e022960
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libvisual/default.nix           | 36 +++----------------
 1 file changed, 5 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/libraries/libvisual/default.nix b/pkgs/development/libraries/libvisual/default.nix
index 52ea32f75832..d49357600dcf 100644
--- a/pkgs/development/libraries/libvisual/default.nix
+++ b/pkgs/development/libraries/libvisual/default.nix
@@ -4,51 +4,25 @@
 , fetchpatch
 , SDL
 , autoreconfHook
+, autoconf-archive
 , glib
 , pkg-config
 }:
 
 stdenv.mkDerivation rec {
   pname = "libvisual";
-  version = "0.4.1";
+  version = "0.4.2";
 
   src = fetchurl {
-    url = "mirror://sourceforge/libvisual/${pname}-${version}.tar.gz";
-    hash = "sha256-qhKHdBf3bTZC2fTHIzAjgNgzF1Y51jpVZB0Bkopd230=";
+    url = "https://github.com/Libvisual/libvisual/releases/download/libvisual-${version}/libvisual-${version}.tar.gz";
+    hash = "sha256-Ywhf2YNcQsk5nqa7E6fr1LFUes51xFlc6Ol1lRK9mYo=";
   };
 
   outputs = [ "out" "dev" ];
-
-  patches = [
-    # pull upstream fix for SDL1 cross-compilation.
-    #   https://github.com/Libvisual/libvisual/pull/238
-    (fetchpatch {
-      name = "sdl-cross-prereq.patch";
-      url = "https://github.com/Libvisual/libvisual/commit/7902d24aa1a552619a5738339b3823e90dd3b865.patch";
-      hash = "sha256-84u8klHDAw/q4d+9L4ROAr7XsbXItHrhaEKkTEMSPcc=";
-      # remove extra libvisual prefix
-      stripLen = 1;
-      # pull in only useful configure.ac changes.
-      excludes = [ "Makefile.am" ];
-    })
-    (fetchpatch {
-      name = "sdl-cross-pc.patch";
-      url = "https://github.com/Libvisual/libvisual/commit/f79a2e8d21ad1d7fe26e2aa83cea4c9f48f9e392.patch";
-      hash = "sha256-8c7SdLxXC8K9BAwj7DzozsZAcbs5l1xuBqky9LJ1MfM=";
-      # remove extra libvisual prefix
-      stripLen = 1;
-    })
-  ];
-
   strictDeps = true;
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  nativeBuildInputs = [ autoreconfHook autoconf-archive pkg-config ];
   buildInputs = [ SDL glib ];
 
-  configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    # Remove once "sdl-cross-prereq.patch" patch above is removed.
-    "--disable-lv-tool"
-  ];
-
   meta = {
     description = "An abstraction library for audio visualisations";
     homepage = "https://sourceforge.net/projects/libvisual/";
