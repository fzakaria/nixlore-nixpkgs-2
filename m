From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] deliantra: refactor and override stdenv
Date: Sat, 16 Apr 2022 05:12:01 +0000
Message-ID: <168877.patch.a8b50d73b245@nixpkgs.nixlore.dev>
In-Reply-To: <168877@nixpkgs.nixlore.dev>
References: <168877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168877/commits/a8b50d73b2450fcaa181ae53076f538355af3d8c
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/deliantra/arch.nix             | 25 +++++++++++
 pkgs/games/deliantra/data.nix             | 21 +++++++++
 pkgs/games/deliantra/default.nix          | 10 -----
 pkgs/games/deliantra/deliantra-arch.nix   | 25 -----------
 pkgs/games/deliantra/deliantra-data.nix   | 21 ---------
 pkgs/games/deliantra/deliantra-maps.nix   | 25 -----------
 pkgs/games/deliantra/deliantra-server.nix | 48 ---------------------
 pkgs/games/deliantra/maps.nix             | 25 +++++++++++
 pkgs/games/deliantra/server.nix           | 52 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           | 14 +++++-
 10 files changed, 135 insertions(+), 131 deletions(-)
 create mode 100644 pkgs/games/deliantra/arch.nix
 create mode 100644 pkgs/games/deliantra/data.nix
 delete mode 100644 pkgs/games/deliantra/default.nix
 delete mode 100644 pkgs/games/deliantra/deliantra-arch.nix
 delete mode 100644 pkgs/games/deliantra/deliantra-data.nix
 delete mode 100644 pkgs/games/deliantra/deliantra-maps.nix
 delete mode 100644 pkgs/games/deliantra/deliantra-server.nix
 create mode 100644 pkgs/games/deliantra/maps.nix
 create mode 100644 pkgs/games/deliantra/server.nix

diff --git a/pkgs/games/deliantra/arch.nix b/pkgs/games/deliantra/arch.nix
new file mode 100644
index 000000000000..2201ca2d1f5f
--- /dev/null
+++ b/pkgs/games/deliantra/arch.nix
@@ -0,0 +1,25 @@
+{ stdenv, lib, fetchurl, deliantra-server }:
+
+stdenv.mkDerivation rec {
+  pname = "deliantra-arch";
+  version = "3.1";
+
+  src = fetchurl {
+    url = "http://dist.schmorp.de/deliantra/${pname}-${version}.tar.xz";
+    sha256 = "1xzhv48g90hwkzgx9nfjm81ivg6hchkik9ldimi8ijb4j393kvsz";
+  };
+
+  installPhase = ''
+    mkdir -p "$out"
+    export DELIANTRA_DATADIR="$out"
+    ${deliantra-server}/bin/cfutil --install-arch .
+  '';
+
+  meta = with lib; {
+    description = "Archetype data for the Deliantra free MMORPG";
+    homepage = "http://www.deliantra.net/";
+    license = with licenses; [ gpl2Plus agpl3Plus ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ToxicFrog ];
+  };
+}
diff --git a/pkgs/games/deliantra/data.nix b/pkgs/games/deliantra/data.nix
new file mode 100644
index 000000000000..31ed7d0f0118
--- /dev/null
+++ b/pkgs/games/deliantra/data.nix
@@ -0,0 +1,21 @@
+{ stdenv, lib, fetchurl, deliantra-maps, deliantra-arch, deliantra-server, symlinkJoin }:
+
+symlinkJoin rec {
+  name = "deliantra-data-${version}";
+  version = "M${deliantra-maps.version}+A${deliantra-arch.version}";
+
+  paths = [
+    deliantra-maps
+    deliantra-arch
+    "${deliantra-server}/share/deliantra-server"
+  ];
+
+  meta = with lib; {
+    description = "Combined game data (maps + archetypes) for the Deliantra free MMORPG";
+    homepage = "http://www.deliantra.net/";
+    license = with licenses; [ gpl2Plus agpl3Plus ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ToxicFrog ];
+    hydraPlatforms = [];
+  };
+}
diff --git a/pkgs/games/deliantra/default.nix b/pkgs/games/deliantra/default.nix
deleted file mode 100644
index 76a06c960187..000000000000
--- a/pkgs/games/deliantra/default.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-pkgs:
-
-let
-  callPackage = pkgs.callPackage;
-in {
-  deliantra-server = callPackage ./deliantra-server.nix {};
-  deliantra-arch = callPackage ./deliantra-arch.nix {};
-  deliantra-maps = callPackage ./deliantra-maps.nix {};
-  deliantra-data = callPackage ./deliantra-data.nix {};
-}
diff --git a/pkgs/games/deliantra/deliantra-arch.nix b/pkgs/games/deliantra/deliantra-arch.nix
deleted file mode 100644
index 2201ca2d1f5f..000000000000
--- a/pkgs/games/deliantra/deliantra-arch.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, lib, fetchurl, deliantra-server }:
-
-stdenv.mkDerivation rec {
-  pname = "deliantra-arch";
-  version = "3.1";
-
-  src = fetchurl {
-    url = "http://dist.schmorp.de/deliantra/${pname}-${version}.tar.xz";
-    sha256 = "1xzhv48g90hwkzgx9nfjm81ivg6hchkik9ldimi8ijb4j393kvsz";
-  };
-
-  installPhase = ''
-    mkdir -p "$out"
-    export DELIANTRA_DATADIR="$out"
-    ${deliantra-server}/bin/cfutil --install-arch .
-  '';
-
-  meta = with lib; {
-    description = "Archetype data for the Deliantra free MMORPG";
-    homepage = "http://www.deliantra.net/";
-    license = with licenses; [ gpl2Plus agpl3Plus ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ ToxicFrog ];
-  };
-}
diff --git a/pkgs/games/deliantra/deliantra-data.nix b/pkgs/games/deliantra/deliantra-data.nix
deleted file mode 100644
index 31ed7d0f0118..000000000000
--- a/pkgs/games/deliantra/deliantra-data.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ stdenv, lib, fetchurl, deliantra-maps, deliantra-arch, deliantra-server, symlinkJoin }:
-
-symlinkJoin rec {
-  name = "deliantra-data-${version}";
-  version = "M${deliantra-maps.version}+A${deliantra-arch.version}";
-
-  paths = [
-    deliantra-maps
-    deliantra-arch
-    "${deliantra-server}/share/deliantra-server"
-  ];
-
-  meta = with lib; {
-    description = "Combined game data (maps + archetypes) for the Deliantra free MMORPG";
-    homepage = "http://www.deliantra.net/";
-    license = with licenses; [ gpl2Plus agpl3Plus ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ ToxicFrog ];
-    hydraPlatforms = [];
-  };
-}
diff --git a/pkgs/games/deliantra/deliantra-maps.nix b/pkgs/games/deliantra/deliantra-maps.nix
deleted file mode 100644
index 1f87178102a0..000000000000
--- a/pkgs/games/deliantra/deliantra-maps.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ stdenv, lib, fetchurl, deliantra-server }:
-
-stdenv.mkDerivation rec {
-  pname = "deliantra-maps";
-  version = "3.1";
-
-  src = fetchurl {
-    url = "http://dist.schmorp.de/deliantra/${pname}-${version}.tar.xz";
-    sha256 = "0zbwzya28s1xpnbrmqkqvfrzns03zdjd8a9w9nk665aif6rw2zbz";
-  };
-
-  installPhase = ''
-    mkdir -p "$out/maps"
-    export DELIANTRA_DATADIR="$out"
-    ${deliantra-server}/bin/cfutil --install-maps .
-  '';
-
-  meta = with lib; {
-    description = "Map data for the Deliantra free MMORPG";
-    homepage = "http://www.deliantra.net/";
-    license = with licenses; [ gpl2Plus agpl3Plus ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ ToxicFrog ];
-  };
-}
diff --git a/pkgs/games/deliantra/deliantra-server.nix b/pkgs/games/deliantra/deliantra-server.nix
deleted file mode 100644
index e333b7a472f5..000000000000
--- a/pkgs/games/deliantra/deliantra-server.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ stdenv, lib, fetchurl, perlPackages
-, autoconf, perl, gperf, optipng, pngnq, rsync, imagemagick, blitz
-, pkg-config, glib, boost, makeWrapper
-}:
-
-let
-  perl-deps = with perlPackages; [
-    AnyEvent AnyEventAIO AnyEventBDB AnyEventIRC
-    CompressLZF commonsense Coro CoroEV
-    Deliantra DigestSHA1 EV PodPOM SafeHole URI YAMLLibYAML
-  ];
-in
-stdenv.mkDerivation rec {
-  pname = "deliantra-server";
-  version = "3.1";
-
-  src = fetchurl {
-    url = "http://dist.schmorp.de/deliantra/${pname}-${version}.tar.xz";
-    sha256 = "0v0m2m9fxq143aknh7jb3qj8bnpjrs3bpbbx07c18516y3izr71d";
-  };
-
-  nativeBuildInputs = [
-    autoconf perl gperf optipng pngnq rsync imagemagick
-    pkg-config makeWrapper
-  ];
-  propagatedBuildInputs = perl-deps;
-  buildInputs = [
-    blitz boost glib
-  ];
-
-  hardeningDisable = [ "format" ];
-  patches = [
-    ./0001-abs.patch
-    ./0002-datadir.patch
-  ];
-  postFixup = ''
-    wrapProgram $out/bin/cfutil --prefix PERL5LIB : $PERL5LIB
-    wrapProgram $out/bin/deliantra-server --prefix PERL5LIB : $PERL5LIB
-  '';
-
-  meta = with lib; {
-    description = "Server for the Deliantra free MMORPG";
-    homepage = "http://www.deliantra.net/";
-    license = with licenses; [ gpl2Plus agpl3Plus ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ ToxicFrog ];
-  };
-}
diff --git a/pkgs/games/deliantra/maps.nix b/pkgs/games/deliantra/maps.nix
new file mode 100644
index 000000000000..1f87178102a0
--- /dev/null
+++ b/pkgs/games/deliantra/maps.nix
@@ -0,0 +1,25 @@
+{ stdenv, lib, fetchurl, deliantra-server }:
+
+stdenv.mkDerivation rec {
+  pname = "deliantra-maps";
+  version = "3.1";
+
+  src = fetchurl {
+    url = "http://dist.schmorp.de/deliantra/${pname}-${version}.tar.xz";
+    sha256 = "0zbwzya28s1xpnbrmqkqvfrzns03zdjd8a9w9nk665aif6rw2zbz";
+  };
+
+  installPhase = ''
+    mkdir -p "$out/maps"
+    export DELIANTRA_DATADIR="$out"
+    ${deliantra-server}/bin/cfutil --install-maps .
+  '';
+
+  meta = with lib; {
+    description = "Map data for the Deliantra free MMORPG";
+    homepage = "http://www.deliantra.net/";
+    license = with licenses; [ gpl2Plus agpl3Plus ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ToxicFrog ];
+  };
+}
diff --git a/pkgs/games/deliantra/server.nix b/pkgs/games/deliantra/server.nix
new file mode 100644
index 000000000000..4185a46120e5
--- /dev/null
+++ b/pkgs/games/deliantra/server.nix
@@ -0,0 +1,52 @@
+{ stdenv, lib, fetchurl, perlPackages
+, autoconf, perl, gperf, optipng, pngnq, rsync, imagemagick, blitz
+, pkg-config, glib, boost, makeWrapper
+}:
+
+let
+  perl-deps = with perlPackages; [
+    AnyEvent AnyEventAIO AnyEventBDB AnyEventIRC
+    CompressLZF commonsense Coro CoroEV
+    Deliantra DigestSHA1 EV PodPOM SafeHole URI YAMLLibYAML
+  ];
+in
+stdenv.mkDerivation rec {
+  pname = "deliantra-server";
+  version = "3.1";
+
+  src = fetchurl {
+    url = "http://dist.schmorp.de/deliantra/${pname}-${version}.tar.xz";
+    sha256 = "0v0m2m9fxq143aknh7jb3qj8bnpjrs3bpbbx07c18516y3izr71d";
+  };
+
+  nativeBuildInputs = [
+    autoconf perl gperf optipng pngnq rsync imagemagick
+    pkg-config makeWrapper
+  ];
+
+  propagatedBuildInputs = perl-deps;
+
+  buildInputs = [
+    blitz boost glib
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  patches = [
+    ./0001-abs.patch
+    ./0002-datadir.patch
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/cfutil --prefix PERL5LIB : $PERL5LIB
+    wrapProgram $out/bin/deliantra-server --prefix PERL5LIB : $PERL5LIB
+  '';
+
+  meta = with lib; {
+    description = "Server for the Deliantra free MMORPG";
+    homepage = "http://www.deliantra.net/";
+    license = with licenses; [ gpl2Plus agpl3Plus ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ToxicFrog ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00110a4e0674..bc6a84fd8ce8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31121,8 +31121,18 @@ with pkgs;
 
   cuyo = callPackage ../games/cuyo { };
 
-  inherit (import ../games/deliantra pkgs)
-    deliantra-server deliantra-arch deliantra-maps deliantra-data;
+  deliantra-server = callPackage ../games/deliantra/server.nix {
+    stdenv = if stdenv.cc.isGNU then gcc10Stdenv else stdenv;
+  };
+  deliantra-arch = callPackage ../games/deliantra/arch.nix {
+    stdenv = if stdenv.cc.isGNU then gcc10Stdenv else stdenv;
+  };
+  deliantra-maps = callPackage ../games/deliantra/maps.nix {
+    stdenv = if stdenv.cc.isGNU then gcc10Stdenv else stdenv;
+  };
+  deliantra-data = callPackage ../games/deliantra/data.nix {
+    stdenv = if stdenv.cc.isGNU then gcc10Stdenv else stdenv;
+  };
 
   ddnet = callPackage ../games/ddnet { };
 
