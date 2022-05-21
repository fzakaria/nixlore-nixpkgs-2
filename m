From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Move geospatial servers into its own folder
Date: Sat, 21 May 2022 23:04:55 +0000
Message-ID: <173934.patch.156532fdc0ff@nixpkgs.nixlore.dev>
In-Reply-To: <173934@nixpkgs.nixlore.dev>
References: <173934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173934/commits/156532fdc0ff066af6b0ad442bdda2649077bd90
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/geospatial/mapcache/default.nix  | 59 ++++++++++++++++++
 pkgs/servers/geospatial/mapserver/default.nix | 60 +++++++++++++++++++
 pkgs/servers/geospatial/martin/default.nix    | 27 +++++++++
 .../geospatial/mbtileserver/default.nix       | 24 ++++++++
 .../geospatial/pg_featureserv/default.nix     | 25 ++++++++
 .../geospatial/pg_tileserv/default.nix        | 27 +++++++++
 pkgs/servers/geospatial/t-rex/default.nix     | 29 +++++++++
 pkgs/servers/geospatial/tegola/default.nix    | 27 +++++++++
 pkgs/servers/geospatial/tile38/default.nix    | 30 ++++++++++
 pkgs/servers/mapcache/default.nix             | 59 ------------------
 pkgs/servers/mapserver/default.nix            | 60 -------------------
 pkgs/servers/martin/default.nix               | 27 ---------
 pkgs/servers/mbtileserver/default.nix         | 24 --------
 pkgs/servers/pg_featureserv/default.nix       | 25 --------
 pkgs/servers/pg_tileserv/default.nix          | 27 ---------
 pkgs/servers/t-rex/default.nix                | 29 ---------
 pkgs/servers/tegola/default.nix               | 27 ---------
 pkgs/servers/tile38/default.nix               | 30 ----------
 pkgs/top-level/all-packages.nix               | 18 +++---
 19 files changed, 317 insertions(+), 317 deletions(-)
 create mode 100644 pkgs/servers/geospatial/mapcache/default.nix
 create mode 100644 pkgs/servers/geospatial/mapserver/default.nix
 create mode 100644 pkgs/servers/geospatial/martin/default.nix
 create mode 100644 pkgs/servers/geospatial/mbtileserver/default.nix
 create mode 100644 pkgs/servers/geospatial/pg_featureserv/default.nix
 create mode 100644 pkgs/servers/geospatial/pg_tileserv/default.nix
 create mode 100644 pkgs/servers/geospatial/t-rex/default.nix
 create mode 100644 pkgs/servers/geospatial/tegola/default.nix
 create mode 100644 pkgs/servers/geospatial/tile38/default.nix
 delete mode 100644 pkgs/servers/mapcache/default.nix
 delete mode 100644 pkgs/servers/mapserver/default.nix
 delete mode 100644 pkgs/servers/martin/default.nix
 delete mode 100644 pkgs/servers/mbtileserver/default.nix
 delete mode 100644 pkgs/servers/pg_featureserv/default.nix
 delete mode 100644 pkgs/servers/pg_tileserv/default.nix
 delete mode 100644 pkgs/servers/t-rex/default.nix
 delete mode 100644 pkgs/servers/tegola/default.nix
 delete mode 100644 pkgs/servers/tile38/default.nix

diff --git a/pkgs/servers/geospatial/mapcache/default.nix b/pkgs/servers/geospatial/mapcache/default.nix
new file mode 100644
index 000000000000..3eae9c2b33cb
--- /dev/null
+++ b/pkgs/servers/geospatial/mapcache/default.nix
@@ -0,0 +1,59 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
+, apacheHttpd, apr, aprutil, curl, db, fcgi, gdal, geos
+, libgeotiff, libjpeg, libpng, libtiff, pcre, pixman, proj, sqlite, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mapcache";
+  version = "1.12.1";
+
+  src = fetchFromGitHub {
+    owner = "MapServer";
+    repo = pname;
+    rev = "rel-${lib.replaceStrings [ "." ] [ "-" ] version}";
+    sha256 = "sha256-NuiZMWcmsN5wDCd37Hvj3cazwT3Ea+OknV/YR3urZB0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    apacheHttpd
+    apr
+    aprutil
+    curl
+    db
+    fcgi
+    gdal
+    geos
+    libgeotiff
+    libjpeg
+    libpng
+    libtiff
+    pcre
+    pixman
+    proj
+    sqlite
+    zlib
+  ];
+
+  cmakeFlags = [
+    "-DWITH_BERKELEY_DB=ON"
+    "-DWITH_MEMCACHE=ON"
+    "-DWITH_TIFF=ON"
+    "-DWITH_GEOTIFF=ON"
+    "-DWITH_PCRE=ON"
+    "-DAPACHE_MODULE_DIR=${placeholder "out"}/modules"
+  ];
+
+  meta = with lib; {
+    description = "A server that implements tile caching to speed up access to WMS layers";
+    homepage = "https://mapserver.org/mapcache/";
+    changelog = "https://www.mapserver.org/development/changelog/mapcache/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/geospatial/mapserver/default.nix b/pkgs/servers/geospatial/mapserver/default.nix
new file mode 100644
index 000000000000..9ec9ad01bc87
--- /dev/null
+++ b/pkgs/servers/geospatial/mapserver/default.nix
@@ -0,0 +1,60 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
+, cairo, curl, fcgi, freetype, fribidi, gdal, geos, giflib, harfbuzz
+, libjpeg, libpng, librsvg, libxml2, postgresql, proj, protobufc, zlib
+, withPython ? true, swig, python3
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mapserver";
+  version = "7.6.4";
+
+  src = fetchFromGitHub {
+    owner = "MapServer";
+    repo = "MapServer";
+    rev = "rel-${lib.replaceStrings [ "." ] [ "-" ] version}";
+    sha256 = "sha256-NMo/7CtWYIP1oPKki09oDWLCbj2vPk3xCU4rkHq8YKY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ] ++ lib.optional withPython [ swig python3.pkgs.setuptools ];
+
+  buildInputs = [
+    cairo
+    curl
+    fcgi
+    freetype
+    fribidi
+    gdal
+    geos
+    giflib
+    harfbuzz
+    libjpeg
+    libpng
+    librsvg
+    libxml2
+    postgresql
+    proj
+    protobufc
+    zlib
+  ] ++ lib.optional withPython python3;
+
+  cmakeFlags = [
+    "-DWITH_KML=ON"
+    "-DWITH_SOS=ON"
+    "-DWITH_RSVG=ON"
+    "-DWITH_CURL=ON"
+    "-DWITH_CLIENT_WMS=ON"
+    "-DWITH_CLIENT_WFS=ON"
+  ] ++ lib.optional withPython "-DWITH_PYTHON=ON";
+
+  meta = with lib; {
+    description = "Platform for publishing spatial data and interactive mapping applications to the web";
+    homepage = "https://mapserver.org/";
+    changelog = "https://mapserver.org/development/changelog/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/geospatial/martin/default.nix b/pkgs/servers/geospatial/martin/default.nix
new file mode 100644
index 000000000000..78eaeb7ce8b1
--- /dev/null
+++ b/pkgs/servers/geospatial/martin/default.nix
@@ -0,0 +1,27 @@
+{ lib, stdenv, rustPlatform, fetchFromGitHub, Security }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "martin";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "urbica";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1i9zhmjkgid4s90n52wqmrl3lwswcaxd6d47ssycgjl1nv0jla4k";
+  };
+
+  cargoSha256 = "1jgl8s6h4pqhn189swrhn896kw1rkmqpf7dq52ry2rdci80g02nq";
+
+  buildInputs = with stdenv; lib.optional isDarwin Security;
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Blazing fast and lightweight PostGIS vector tiles server";
+    homepage = "https://martin.urbica.co/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = with platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/servers/geospatial/mbtileserver/default.nix b/pkgs/servers/geospatial/mbtileserver/default.nix
new file mode 100644
index 000000000000..c928fcfbe6dd
--- /dev/null
+++ b/pkgs/servers/geospatial/mbtileserver/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "mbtileserver";
+  version = "0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "consbio";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-aa0YsP+SYYDtaSstTfluEe0/+yDl82KHUSss8LZ2gOc=";
+  };
+
+  vendorSha256 = "sha256-eVnL+28eOgbR0bjWv7XotcHDl5309EO0wV8AGMslvZw=";
+
+  meta = with lib; {
+    description = "A simple Go-based server for map tiles stored in mbtiles format";
+    homepage = "https://github.com/consbio/mbtileserver";
+    changelog = "https://github.com/consbio/mbtileserver/blob/v${version}/CHANGELOG.md";
+    license = licenses.isc;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/geospatial/pg_featureserv/default.nix b/pkgs/servers/geospatial/pg_featureserv/default.nix
new file mode 100644
index 000000000000..9a4fd071338e
--- /dev/null
+++ b/pkgs/servers/geospatial/pg_featureserv/default.nix
@@ -0,0 +1,25 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  pname = "pg_featureserv";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "CrunchyData";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0lfsbsgcb7z8ljxn1by37rbx02vaprrpacybk1kja1rjli7ik7m9";
+  };
+
+  vendorSha256 = "1jqrkx850ghmpnfjhqky93r8fq7q63m5ivs0lzljzbvn7ya75f2r";
+
+  ldflags = [ "-s" "-w" "-X github.com/CrunchyData/pg_featureserv/conf.setVersion=${version}" ];
+
+  meta = with lib; {
+    description = "Lightweight RESTful Geospatial Feature Server for PostGIS in Go";
+    homepage = "https://github.com/CrunchyData/pg_featureserv";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/geospatial/pg_tileserv/default.nix b/pkgs/servers/geospatial/pg_tileserv/default.nix
new file mode 100644
index 000000000000..a380af0311b3
--- /dev/null
+++ b/pkgs/servers/geospatial/pg_tileserv/default.nix
@@ -0,0 +1,27 @@
+{ lib, fetchFromGitHub, buildGoModule }:
+
+buildGoModule rec {
+  pname = "pg_tileserv";
+  version = "1.0.8";
+
+  src = fetchFromGitHub {
+    owner = "CrunchyData";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "07xj807cbggnh8k7d2i7h326p4wjb8sz5ng0hbdnznvyc4sb2cdw";
+  };
+
+  vendorSha256 = "sha256-qdlh9H039GwKTxOhx+dzyUHkzJbaOeuguKnBOyAPe/E=";
+
+  ldflags = [ "-s" "-w" "-X main.programVersion=${version}" ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A very thin PostGIS-only tile server in Go";
+    homepage = "https://github.com/CrunchyData/pg_tileserv";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/geospatial/t-rex/default.nix b/pkgs/servers/geospatial/t-rex/default.nix
new file mode 100644
index 000000000000..fb132da85876
--- /dev/null
+++ b/pkgs/servers/geospatial/t-rex/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, rustPlatform, fetchFromGitHub, pkg-config, gdal, openssl, Security }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "t-rex";
+  version = "0.14.3";
+
+  src = fetchFromGitHub {
+    owner = "t-rex-tileserver";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-LUVk5li2cl/LKbhKOh6Bbwav0GEuI/vUbDPLn7NSRIs=";
+  };
+
+  cargoHash = "sha256-I4QmjTTKUp9iugEwzM0xCcNLvF5ozeBdYmbi8sytY88=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ gdal openssl ] ++ lib.optional stdenv.isDarwin Security;
+
+  meta = with lib; {
+    description = "Vector tile server specialized on publishing MVT tiles";
+    homepage = "https://t-rex.tileserver.ch/";
+    changelog = "https://github.com/t-rex-tileserver/t-rex/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sikmir ];
+    mainProgram = "t_rex";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/geospatial/tegola/default.nix b/pkgs/servers/geospatial/tegola/default.nix
new file mode 100644
index 000000000000..14c1b36581c8
--- /dev/null
+++ b/pkgs/servers/geospatial/tegola/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "tegola";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "go-spatial";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-RSuTZHv3W2SVPAkydz5yB89Ioynp0DO0qaQKut5tokc=";
+  };
+
+  vendorSha256 = null;
+
+  subPackages = [ "cmd/tegola" ];
+
+  ldflags = [ "-s" "-w" "-X github.com/go-spatial/tegola/internal/build.Version=${version}" ];
+
+  meta = with lib; {
+    homepage = "https://www.tegola.io/";
+    description = "Mapbox Vector Tile server";
+    maintainers = with maintainers; [ ingenieroariel ];
+    platforms = platforms.unix;
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/geospatial/tile38/default.nix b/pkgs/servers/geospatial/tile38/default.nix
new file mode 100644
index 000000000000..50342fef59c8
--- /dev/null
+++ b/pkgs/servers/geospatial/tile38/default.nix
@@ -0,0 +1,30 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "tile38";
+  version = "1.28.0";
+
+  src = fetchFromGitHub {
+    owner = "tidwall";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-Kac0iNqJFLLRR+Xu5GlxrsQqvim60uDlToe883++/7g=";
+  };
+
+  vendorSha256 = "sha256-/7dDPUXutyzkWq6EVVINFKzhuaiBCv5GrAF5pWG3ikc=";
+
+  subPackages = [ "cmd/tile38-cli" "cmd/tile38-server" ];
+
+  ldflags = [ "-s" "-w" "-X github.com/tidwall/tile38/core.Version=${version}" ];
+
+  meta = with lib; {
+    description = "Real-time Geospatial and Geofencing";
+    longDescription = ''
+      Tile38 is an in-memory geolocation data store, spatial index, and realtime geofence.
+      It supports a variety of object types including lat/lon points, bounding boxes, XYZ tiles, Geohashes, and GeoJSON.
+    '';
+    homepage = "https://tile38.com/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sikmir ];
+  };
+}
diff --git a/pkgs/servers/mapcache/default.nix b/pkgs/servers/mapcache/default.nix
deleted file mode 100644
index 3eae9c2b33cb..000000000000
--- a/pkgs/servers/mapcache/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
-, apacheHttpd, apr, aprutil, curl, db, fcgi, gdal, geos
-, libgeotiff, libjpeg, libpng, libtiff, pcre, pixman, proj, sqlite, zlib
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mapcache";
-  version = "1.12.1";
-
-  src = fetchFromGitHub {
-    owner = "MapServer";
-    repo = pname;
-    rev = "rel-${lib.replaceStrings [ "." ] [ "-" ] version}";
-    sha256 = "sha256-NuiZMWcmsN5wDCd37Hvj3cazwT3Ea+OknV/YR3urZB0=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    apacheHttpd
-    apr
-    aprutil
-    curl
-    db
-    fcgi
-    gdal
-    geos
-    libgeotiff
-    libjpeg
-    libpng
-    libtiff
-    pcre
-    pixman
-    proj
-    sqlite
-    zlib
-  ];
-
-  cmakeFlags = [
-    "-DWITH_BERKELEY_DB=ON"
-    "-DWITH_MEMCACHE=ON"
-    "-DWITH_TIFF=ON"
-    "-DWITH_GEOTIFF=ON"
-    "-DWITH_PCRE=ON"
-    "-DAPACHE_MODULE_DIR=${placeholder "out"}/modules"
-  ];
-
-  meta = with lib; {
-    description = "A server that implements tile caching to speed up access to WMS layers";
-    homepage = "https://mapserver.org/mapcache/";
-    changelog = "https://www.mapserver.org/development/changelog/mapcache/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/servers/mapserver/default.nix b/pkgs/servers/mapserver/default.nix
deleted file mode 100644
index 9ec9ad01bc87..000000000000
--- a/pkgs/servers/mapserver/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
-, cairo, curl, fcgi, freetype, fribidi, gdal, geos, giflib, harfbuzz
-, libjpeg, libpng, librsvg, libxml2, postgresql, proj, protobufc, zlib
-, withPython ? true, swig, python3
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mapserver";
-  version = "7.6.4";
-
-  src = fetchFromGitHub {
-    owner = "MapServer";
-    repo = "MapServer";
-    rev = "rel-${lib.replaceStrings [ "." ] [ "-" ] version}";
-    sha256 = "sha256-NMo/7CtWYIP1oPKki09oDWLCbj2vPk3xCU4rkHq8YKY=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ] ++ lib.optional withPython [ swig python3.pkgs.setuptools ];
-
-  buildInputs = [
-    cairo
-    curl
-    fcgi
-    freetype
-    fribidi
-    gdal
-    geos
-    giflib
-    harfbuzz
-    libjpeg
-    libpng
-    librsvg
-    libxml2
-    postgresql
-    proj
-    protobufc
-    zlib
-  ] ++ lib.optional withPython python3;
-
-  cmakeFlags = [
-    "-DWITH_KML=ON"
-    "-DWITH_SOS=ON"
-    "-DWITH_RSVG=ON"
-    "-DWITH_CURL=ON"
-    "-DWITH_CLIENT_WMS=ON"
-    "-DWITH_CLIENT_WFS=ON"
-  ] ++ lib.optional withPython "-DWITH_PYTHON=ON";
-
-  meta = with lib; {
-    description = "Platform for publishing spatial data and interactive mapping applications to the web";
-    homepage = "https://mapserver.org/";
-    changelog = "https://mapserver.org/development/changelog/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/servers/martin/default.nix b/pkgs/servers/martin/default.nix
deleted file mode 100644
index 78eaeb7ce8b1..000000000000
--- a/pkgs/servers/martin/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, stdenv, rustPlatform, fetchFromGitHub, Security }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "martin";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "urbica";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "1i9zhmjkgid4s90n52wqmrl3lwswcaxd6d47ssycgjl1nv0jla4k";
-  };
-
-  cargoSha256 = "1jgl8s6h4pqhn189swrhn896kw1rkmqpf7dq52ry2rdci80g02nq";
-
-  buildInputs = with stdenv; lib.optional isDarwin Security;
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Blazing fast and lightweight PostGIS vector tiles server";
-    homepage = "https://martin.urbica.co/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = with platforms; linux ++ darwin;
-  };
-}
diff --git a/pkgs/servers/mbtileserver/default.nix b/pkgs/servers/mbtileserver/default.nix
deleted file mode 100644
index c928fcfbe6dd..000000000000
--- a/pkgs/servers/mbtileserver/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "mbtileserver";
-  version = "0.8.2";
-
-  src = fetchFromGitHub {
-    owner = "consbio";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-aa0YsP+SYYDtaSstTfluEe0/+yDl82KHUSss8LZ2gOc=";
-  };
-
-  vendorSha256 = "sha256-eVnL+28eOgbR0bjWv7XotcHDl5309EO0wV8AGMslvZw=";
-
-  meta = with lib; {
-    description = "A simple Go-based server for map tiles stored in mbtiles format";
-    homepage = "https://github.com/consbio/mbtileserver";
-    changelog = "https://github.com/consbio/mbtileserver/blob/v${version}/CHANGELOG.md";
-    license = licenses.isc;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/servers/pg_featureserv/default.nix b/pkgs/servers/pg_featureserv/default.nix
deleted file mode 100644
index 9a4fd071338e..000000000000
--- a/pkgs/servers/pg_featureserv/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, fetchFromGitHub, buildGoModule }:
-
-buildGoModule rec {
-  pname = "pg_featureserv";
-  version = "1.2.0";
-
-  src = fetchFromGitHub {
-    owner = "CrunchyData";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0lfsbsgcb7z8ljxn1by37rbx02vaprrpacybk1kja1rjli7ik7m9";
-  };
-
-  vendorSha256 = "1jqrkx850ghmpnfjhqky93r8fq7q63m5ivs0lzljzbvn7ya75f2r";
-
-  ldflags = [ "-s" "-w" "-X github.com/CrunchyData/pg_featureserv/conf.setVersion=${version}" ];
-
-  meta = with lib; {
-    description = "Lightweight RESTful Geospatial Feature Server for PostGIS in Go";
-    homepage = "https://github.com/CrunchyData/pg_featureserv";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/servers/pg_tileserv/default.nix b/pkgs/servers/pg_tileserv/default.nix
deleted file mode 100644
index a380af0311b3..000000000000
--- a/pkgs/servers/pg_tileserv/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, fetchFromGitHub, buildGoModule }:
-
-buildGoModule rec {
-  pname = "pg_tileserv";
-  version = "1.0.8";
-
-  src = fetchFromGitHub {
-    owner = "CrunchyData";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "07xj807cbggnh8k7d2i7h326p4wjb8sz5ng0hbdnznvyc4sb2cdw";
-  };
-
-  vendorSha256 = "sha256-qdlh9H039GwKTxOhx+dzyUHkzJbaOeuguKnBOyAPe/E=";
-
-  ldflags = [ "-s" "-w" "-X main.programVersion=${version}" ];
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "A very thin PostGIS-only tile server in Go";
-    homepage = "https://github.com/CrunchyData/pg_tileserv";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/servers/t-rex/default.nix b/pkgs/servers/t-rex/default.nix
deleted file mode 100644
index fb132da85876..000000000000
--- a/pkgs/servers/t-rex/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, rustPlatform, fetchFromGitHub, pkg-config, gdal, openssl, Security }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "t-rex";
-  version = "0.14.3";
-
-  src = fetchFromGitHub {
-    owner = "t-rex-tileserver";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-LUVk5li2cl/LKbhKOh6Bbwav0GEuI/vUbDPLn7NSRIs=";
-  };
-
-  cargoHash = "sha256-I4QmjTTKUp9iugEwzM0xCcNLvF5ozeBdYmbi8sytY88=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ gdal openssl ] ++ lib.optional stdenv.isDarwin Security;
-
-  meta = with lib; {
-    description = "Vector tile server specialized on publishing MVT tiles";
-    homepage = "https://t-rex.tileserver.ch/";
-    changelog = "https://github.com/t-rex-tileserver/t-rex/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sikmir ];
-    mainProgram = "t_rex";
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/servers/tegola/default.nix b/pkgs/servers/tegola/default.nix
deleted file mode 100644
index 14c1b36581c8..000000000000
--- a/pkgs/servers/tegola/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "tegola";
-  version = "0.15.0";
-
-  src = fetchFromGitHub {
-    owner = "go-spatial";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-RSuTZHv3W2SVPAkydz5yB89Ioynp0DO0qaQKut5tokc=";
-  };
-
-  vendorSha256 = null;
-
-  subPackages = [ "cmd/tegola" ];
-
-  ldflags = [ "-s" "-w" "-X github.com/go-spatial/tegola/internal/build.Version=${version}" ];
-
-  meta = with lib; {
-    homepage = "https://www.tegola.io/";
-    description = "Mapbox Vector Tile server";
-    maintainers = with maintainers; [ ingenieroariel ];
-    platforms = platforms.unix;
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/tile38/default.nix b/pkgs/servers/tile38/default.nix
deleted file mode 100644
index 50342fef59c8..000000000000
--- a/pkgs/servers/tile38/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "tile38";
-  version = "1.28.0";
-
-  src = fetchFromGitHub {
-    owner = "tidwall";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-Kac0iNqJFLLRR+Xu5GlxrsQqvim60uDlToe883++/7g=";
-  };
-
-  vendorSha256 = "sha256-/7dDPUXutyzkWq6EVVINFKzhuaiBCv5GrAF5pWG3ikc=";
-
-  subPackages = [ "cmd/tile38-cli" "cmd/tile38-server" ];
-
-  ldflags = [ "-s" "-w" "-X github.com/tidwall/tile38/core.Version=${version}" ];
-
-  meta = with lib; {
-    description = "Real-time Geospatial and Geofencing";
-    longDescription = ''
-      Tile38 is an in-memory geolocation data store, spatial index, and realtime geofence.
-      It supports a variety of object types including lat/lon points, bounding boxes, XYZ tiles, Geohashes, and GeoJSON.
-    '';
-    homepage = "https://tile38.com/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sikmir ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2b8f14efb1b..6eceb41f904a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7671,11 +7671,11 @@ with pkgs;
 
   mani = callPackage ../development/tools/mani { };
 
-  mapcache = callPackage ../servers/mapcache { };
+  mapcache = callPackage ../servers/geospatial/mapcache { };
 
-  mapserver = callPackage ../servers/mapserver { };
+  mapserver = callPackage ../servers/geospatial/mapserver { };
 
-  martin = callPackage ../servers/martin {
+  martin = callPackage ../servers/geospatial/martin {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
@@ -10893,7 +10893,7 @@ with pkgs;
 
   tidy-viewer = callPackage ../tools/text/tidy-viewer { };
 
-  tile38 = callPackage ../servers/tile38 { };
+  tile38 = callPackage ../servers/geospatial/tile38 { };
 
   tiled = libsForQt5.callPackage ../applications/editors/tiled { };
 
@@ -11509,7 +11509,7 @@ with pkgs;
 
   td = callPackage ../tools/misc/td { };
 
-  tegola = callPackage ../servers/tegola {};
+  tegola = callPackage ../servers/geospatial/tegola {};
 
   tftp-hpa = callPackage ../tools/networking/tftp-hpa {};
 
@@ -13086,7 +13086,7 @@ with pkgs;
 
   remarkable2-toolchain = callPackage ../development/tools/misc/remarkable/remarkable2-toolchain { };
 
-  t-rex = callPackage ../servers/t-rex {
+  t-rex = callPackage ../servers/geospatial/t-rex {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
@@ -21959,7 +21959,7 @@ with pkgs;
 
   mattermost-desktop = callPackage ../applications/networking/instant-messengers/mattermost-desktop { };
 
-  mbtileserver = callPackage ../servers/mbtileserver { };
+  mbtileserver = callPackage ../servers/geospatial/mbtileserver { };
 
   memcached = callPackage ../servers/memcached {};
 
@@ -22201,9 +22201,9 @@ with pkgs;
 
   tomcat-native = callPackage ../servers/http/tomcat/tomcat-native.nix { };
 
-  pg_featureserv = callPackage ../servers/pg_featureserv { };
+  pg_featureserv = callPackage ../servers/geospatial/pg_featureserv { };
 
-  pg_tileserv = callPackage ../servers/pg_tileserv { };
+  pg_tileserv = callPackage ../servers/geospatial/pg_tileserv { };
 
   pies = callPackage ../servers/pies { };
 
