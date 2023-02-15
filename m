From: =?utf-8?q?Nguy=E1=BB=85n_Gia_Phong?= <mcsinyx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mpg123: add lib-only derivation not depending on sound servers
Date: Wed, 15 Feb 2023 17:59:20 +0000
Message-ID: <216507.patch.15b78e83f092@nixpkgs.nixlore.dev>
In-Reply-To: <216507@nixpkgs.nixlore.dev>
References: <216507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216507/commits/15b78e83f09242d4b2efd00e5b4e5cf14b22a86b
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mpg123/default.nix | 33 ++++++++++++----------
 pkgs/top-level/all-packages.nix            |  4 +++
 2 files changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
index 3eb2cf20ee77..61c9bc03ec8e 100644
--- a/pkgs/applications/audio/mpg123/default.nix
+++ b/pkgs/applications/audio/mpg123/default.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , makeWrapper
 , pkg-config
-, perl
+, libOnly ? false # whether to build only the library
 , withAlsa ? stdenv.hostPlatform.isLinux
 , alsa-lib
 , withPulse ? stdenv.hostPlatform.isLinux
@@ -14,29 +14,32 @@
 , withJack ? stdenv.hostPlatform.isUnix
 , jack
 , withConplay ? !stdenv.hostPlatform.isWindows
+, perl
 }:
 
 stdenv.mkDerivation rec {
-  pname = "mpg123";
+  pname = "${lib.optionalString libOnly "lib"}mpg123";
   version = "1.31.2";
 
   src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.bz2";
+    url = "mirror://sourceforge/mpg123/mpg123-${version}.tar.bz2";
     sha256 = "sha256-sX8ikF4x9DtrQB399qce0Ru30Fb2jbRJ1wufmug5x94=";
   };
 
-  outputs = [ "out" ] ++ lib.optionals withConplay [ "conplay" ];
+  outputs = [ "out" ] ++ lib.optionals (!libOnly && withConplay) [ "conplay" ];
 
-  nativeBuildInputs = lib.optionals withConplay [ makeWrapper ]
-    ++ lib.optionals (withPulse || withJack) [ pkg-config ];
+  nativeBuildInputs = lib.optionals (!libOnly)
+    (lib.optionals withConplay [ makeWrapper ]
+     ++ lib.optionals (withPulse || withJack) [ pkg-config ]);
 
-  buildInputs = lib.optionals withConplay [ perl ]
-    ++ lib.optionals withAlsa [ alsa-lib ]
-    ++ lib.optionals withPulse [ libpulseaudio ]
-    ++ lib.optionals withCoreAudio [ AudioUnit AudioToolbox ]
-    ++ lib.optionals withJack [ jack ];
+  buildInputs = lib.optionals (!libOnly)
+    (lib.optionals withConplay [ perl ]
+     ++ lib.optionals withAlsa [ alsa-lib ]
+     ++ lib.optionals withPulse [ libpulseaudio ]
+     ++ lib.optionals withCoreAudio [ AudioUnit AudioToolbox ]
+     ++ lib.optionals withJack [ jack ]);
 
-  configureFlags = [
+  configureFlags = lib.optionals (!libOnly) [
     "--with-audio=${lib.strings.concatStringsSep "," (
       lib.optional withJack "jack"
       ++ lib.optional withPulse "pulse"
@@ -48,16 +51,16 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  postInstall = lib.optionalString withConplay ''
+  postInstall = lib.optionalString (!libOnly && withConplay) ''
     mkdir -p $conplay/bin
     mv scripts/conplay $conplay/bin/
   '';
 
-  preFixup = lib.optionalString withConplay ''
+  preFixup = lib.optionalString (!libOnly && withConplay) ''
     patchShebangs $conplay/bin/conplay
   '';
 
-  postFixup = lib.optionalString withConplay ''
+  postFixup = lib.optionalString (!libOnly && withConplay) ''
     wrapProgram $conplay/bin/conplay \
       --prefix PATH : $out/bin
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ee84cd2bbd1..2964f684fd44 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31406,6 +31406,10 @@ with pkgs;
     jack = libjack2;
   };
 
+  libmpg123 = mpg123.override {
+    libOnly = true;
+  };
+
   mpg321 = callPackage ../applications/audio/mpg321 { };
 
   mpc-cli = callPackage ../applications/audio/mpc {
