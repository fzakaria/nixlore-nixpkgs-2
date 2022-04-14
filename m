From: "Martin Elias" <melias122@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tvheadend-latest: init at 9a51cea492e4a5579ca3ddf9233fecfa419de078
Date: Thu, 14 Apr 2022 11:20:14 +0000
Message-ID: <168620.patch.5c50c81bfdac@nixpkgs.nixlore.dev>
In-Reply-To: <168620@nixpkgs.nixlore.dev>
References: <168620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168620/commits/5c50c81bfdaca84a026a44f479590650f76bbbfc
X-GitHub-Login: melias122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit allows using tvheadend from master branch, which many of
us are using as default tvheadend version. This is not "unstable"
version, but it is not tagged.
---
 pkgs/servers/tvheadend/default.nix | 145 ++++++++++++++++-------------
 pkgs/top-level/all-packages.nix    |   4 +-
 2 files changed, 84 insertions(+), 65 deletions(-)

diff --git a/pkgs/servers/tvheadend/default.nix b/pkgs/servers/tvheadend/default.nix
index 64e8d423d91b..23f4d4c66b3c 100644
--- a/pkgs/servers/tvheadend/default.nix
+++ b/pkgs/servers/tvheadend/default.nix
@@ -1,82 +1,99 @@
 { lib, stdenv, fetchFromGitHub, cmake, makeWrapper, pkg-config
-, avahi, dbus, gettext, git, gnutar, gzip, bzip2, ffmpeg_4, libiconv, openssl, python2
-, v4l-utils, which, zlib }:
+, avahi, dbus, gettext, git, gnutar, gzip, bzip2, ffmpeg_4, libdvbcsa, libiconv, libopus, libvpx, openssl, python2
+, v4l-utils, which, x264, x265, zlib }:
 
 let
-  version = "4.2.8";
+  versions = {
+    tvheadend = {
+      version = "4.2.8";
+      rev = "v4.2.8";
+      sha256 = "1xq059r2bplaa0nd0wkhw80jfwd962x0h5hgd7fz2yp6largw34m";
+    };
 
-  dtv-scan-tables = stdenv.mkDerivation {
-    pname = "dtv-scan-tables";
-    version = "2020-05-18";
-    src = fetchFromGitHub {
-      owner = "tvheadend";
-      repo = "dtv-scan-tables";
-      rev = "e3138a506a064f6dfd0639d69f383e8e576609da";
-      sha256 = "19ac9ds3rfc2xrqcywsbd1iwcpv7vmql7gp01iikxkzcgm2g2b6w";
+    tvheadend-latest = {
+      version = "master-9a51cea";
+      rev = "9a51cea492e4a5579ca3ddf9233fecfa419de078";
+      sha256 = "1n6da55i8jg90sf3x66xpzcialkwrf5b2hyllymwlv4g2wnr74av";
     };
-    nativeBuildInputs = [ v4l-utils ];
-    installFlags = [ "DATADIR=$(out)" ];
   };
-in stdenv.mkDerivation {
-  pname = "tvheadend";
-  inherit version;
+  common = pname: { version, rev, sha256 }:
+    let
+      dtv-scan-tables = stdenv.mkDerivation {
+        pname = "dtv-scan-tables";
+        version = "2020-05-18";
+        src = fetchFromGitHub {
+          owner = "tvheadend";
+          repo = "dtv-scan-tables";
+          rev = "e3138a506a064f6dfd0639d69f383e8e576609da";
+          sha256 = "19ac9ds3rfc2xrqcywsbd1iwcpv7vmql7gp01iikxkzcgm2g2b6w";
+        };
+        nativeBuildInputs = [ v4l-utils ];
+        installFlags = [ "DATADIR=$(out)" ];
+      };
+    in
 
-  src = fetchFromGitHub {
-    owner  = "tvheadend";
-    repo   = "tvheadend";
-    rev    = "v${version}";
-    sha256 = "1xq059r2bplaa0nd0wkhw80jfwd962x0h5hgd7fz2yp6largw34m";
-  };
+      stdenv.mkDerivation rec {
+        pname = "tvheadend";
+        inherit version;
 
-  buildInputs = [
-    avahi dbus gettext git gnutar gzip bzip2 ffmpeg_4 libiconv openssl python2
-    which zlib
-  ];
+        src = fetchFromGitHub {
+          owner  = "tvheadend";
+          repo   = "tvheadend";
+          rev    = "v${rev}";
+          sha256 = "${sha256}";
+        };
 
-  nativeBuildInputs = [ cmake makeWrapper pkg-config ];
+        buildInputs = [
+          avahi dbus gettext git gnutar gzip bzip2 ffmpeg_4 libdvbcsa libiconv libopus libvpx openssl python2
+          which x264 x265 zlib
+        ];
 
-  NIX_CFLAGS_COMPILE = [ "-Wno-error=format-truncation" "-Wno-error=stringop-truncation" ];
+        nativeBuildInputs = [ cmake makeWrapper pkg-config ];
 
-  # disable dvbscan, as having it enabled causes a network download which
-  # cannot happen during build.  We now include the dtv-scan-tables ourselves
-  configureFlags = [
-    "--disable-dvbscan"
-    "--disable-bintray_cache"
-    "--disable-ffmpeg_static"
-    "--disable-hdhomerun_client"
-    "--disable-hdhomerun_static"
-  ];
+        NIX_CFLAGS_COMPILE = [ "-Wno-error=format-truncation" "-Wno-error=stringop-truncation" ];
 
-  dontUseCmakeConfigure = true;
+        # disable dvbscan, as having it enabled causes a network download which
+        # cannot happen during build.  We now include the dtv-scan-tables ourselves
+        configureFlags = [
+          "--disable-dvbscan"
+          "--disable-bintray_cache"
+          "--disable-ffmpeg_static"
+          "--disable-hdhomerun_client"
+          "--disable-hdhomerun_static"
+        ];
 
-  preConfigure = ''
-    patchShebangs ./configure
+        dontUseCmakeConfigure = true;
 
-    substituteInPlace src/config.c \
-      --replace /usr/bin/tar ${gnutar}/bin/tar
+        preConfigure = ''
+          patchShebangs ./configure
 
-    substituteInPlace src/input/mpegts/scanfile.c \
-      --replace /usr/share/dvb ${dtv-scan-tables}/dvbv5
+          substituteInPlace src/config.c \
+            --replace /usr/bin/tar ${gnutar}/bin/tar
 
-    # the version detection script `support/version` reads this file if it
-    # exists, so let's just use that
-    echo ${version} > rpm/version
-  '';
+          substituteInPlace src/input/mpegts/scanfile.c \
+            --replace /usr/share/dvb ${dtv-scan-tables}/dvbv5
 
-  postInstall = ''
-    wrapProgram $out/bin/tvheadend \
-      --prefix PATH : ${lib.makeBinPath [ bzip2 ]}
-  '';
+          # the version detection script `support/version` reads this file if it
+          # exists, so let's just use that
+          echo ${version} > rpm/version
+        '';
 
-  meta = with lib; {
-    description = "TV streaming server";
-    longDescription = ''
-        Tvheadend is a TV streaming server and recorder for Linux, FreeBSD and Android
-        supporting DVB-S, DVB-S2, DVB-C, DVB-T, ATSC, IPTV, SAT>IP and HDHomeRun as input sources.
-        Tvheadend offers the HTTP (VLC, MPlayer), HTSP (Kodi, Movian) and SAT>IP streaming.'';
-    homepage = "https://tvheadend.org";
-    license = licenses.gpl3;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ simonvandel ];
-  };
-}
+        postInstall = ''
+          wrapProgram $out/bin/tvheadend \
+            --prefix PATH : ${lib.makeBinPath [ bzip2 ]}
+        '';
+
+        meta = with lib; {
+          description = "TV streaming server";
+          longDescription = ''
+              Tvheadend is a TV streaming server and recorder for Linux, FreeBSD and Android
+              supporting DVB-S, DVB-S2, DVB-C, DVB-T, ATSC, IPTV, SAT>IP and HDHomeRun as input sources.
+              Tvheadend offers the HTTP (VLC, MPlayer), HTSP (Kodi, Movian) and SAT>IP streaming.'';
+          homepage = "https://tvheadend.org";
+          license = licenses.gpl3;
+          platforms = platforms.unix;
+          maintainers = with maintainers; [ simonvandel melias122 ];
+        };
+      };
+in
+lib.mapAttrs common versions
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 789360728dfd..c5ed8aa47c1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34471,7 +34471,9 @@ with pkgs;
 
   tvbrowser-bin = callPackage ../applications/misc/tvbrowser/bin.nix { };
 
-  tvheadend = callPackage ../servers/tvheadend { };
+  inherit (callPackages ../servers/tvheadend {})
+    tvheadend
+    tvheadend-latest;
 
   ums = callPackage ../servers/ums { };
 
