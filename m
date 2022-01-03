From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "libcaca: 0.99.beta19 -> 0.99.beta20"
Date: Mon, 03 Jan 2022 12:33:12 +0000
Message-ID: <153321.patch.fa048c7a0501@nixpkgs.nixlore.dev>
In-Reply-To: <153321@nixpkgs.nixlore.dev>
References: <153321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153321/commits/fa048c7a0501dd95d8d8fb17762592c88db580e1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libcaca/default.nix | 38 +++++++++----------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/libraries/libcaca/default.nix b/pkgs/development/libraries/libcaca/default.nix
index b0d09a5f7491..f12409f271f9 100644
--- a/pkgs/development/libraries/libcaca/default.nix
+++ b/pkgs/development/libraries/libcaca/default.nix
@@ -1,32 +1,40 @@
 { lib
 , stdenv
-, fetchFromGitHub
-, autoreconfHook
+, fetchurl
 , imlib2
 , libX11
 , libXext
 , ncurses
 , pkg-config
-, zlib
 , x11Support ? !stdenv.isDarwin
+, zlib
 }:
 
 stdenv.mkDerivation rec {
   pname = "libcaca";
-  version = "0.99.beta20";
+  version = "0.99.beta19";
 
-  src = fetchFromGitHub {
-    owner = "cacalabs";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-N0Lfi0d4kjxirEbIjdeearYWvStkKMyV6lgeyNKXcVw=";
+  src = fetchurl {
+    urls = [
+      "http://fossies.org/linux/privat/${pname}-${version}.tar.gz"
+      "http://caca.zoy.org/files/libcaca/${pname}-${version}.tar.gz"
+    ];
+    hash = "sha256-EotGfE7QMmTBh0BRcqToMEk0LMjML2VfU6LQ7p03cvQ=";
   };
 
+  outputs = [ "bin" "dev" "out" "man" ];
+
+  configureFlags = [
+    (if x11Support then "--enable-x11" else "--disable-x11")
+  ];
+
+  NIX_CFLAGS_COMPILE = lib.optionalString (!x11Support) "-DX_DISPLAY_MISSING";
+
+  enableParallelBuilding = true;
+
   nativeBuildInputs = [
-    autoreconfHook
     pkg-config
   ];
-
   buildInputs = [
     ncurses
     zlib
@@ -36,14 +44,6 @@ stdenv.mkDerivation rec {
     libXext
   ];
 
-  outputs = [ "bin" "dev" "out" "man" ];
-
-  configureFlags = [
-    (if x11Support then "--enable-x11" else "--disable-x11")
-  ];
-
-  NIX_CFLAGS_COMPILE = lib.optionalString (!x11Support) "-DX_DISPLAY_MISSING";
-
   postInstall = ''
     mkdir -p $dev/bin
     mv $bin/bin/caca-config $dev/bin/caca-config
