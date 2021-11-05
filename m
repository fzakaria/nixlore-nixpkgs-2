From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] dcpomatic: init at 2.15.183
Date: Fri, 05 Nov 2021 00:58:16 +0000
Message-ID: <144680.patch.46bd878f0c33@nixpkgs.nixlore.dev>
In-Reply-To: <144680@nixpkgs.nixlore.dev>
References: <144680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144680/commits/46bd878f0c3385f74889150cfb2e70e94991462c
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/dcpomatic/default.nix | 134 ++++++++++++++++++
 .../video/dcpomatic/libdcp-path.patch         |  26 ++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 162 insertions(+)
 create mode 100644 pkgs/applications/video/dcpomatic/default.nix
 create mode 100644 pkgs/applications/video/dcpomatic/libdcp-path.patch

diff --git a/pkgs/applications/video/dcpomatic/default.nix b/pkgs/applications/video/dcpomatic/default.nix
new file mode 100644
index 000000000000..97ee20d89348
--- /dev/null
+++ b/pkgs/applications/video/dcpomatic/default.nix
@@ -0,0 +1,134 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, wafHook
+, python3
+, pkg-config
+, boost
+, bzip2
+, cairomm
+, curl
+, ffmpeg
+, fontconfig
+, glib
+, gtk2
+, icu
+, leqm-nrt
+, libcxml
+, libdcp
+, libGLU
+, libpng
+, libsamplerate
+, libsndfile
+, libssh
+, libsub
+, libtool
+, libxmlxx
+, libzip
+, nanomsg
+, nettle
+, openssl
+, pangomm
+, rtaudio
+, wxGTK31
+, xmlsec
+, substitute
+}:
+
+let
+  openssl-cth = openssl.overrideAttrs (oldAttrs: {
+    version = "${oldAttrs.version}-dcpomatic";
+    patches = (oldAttrs.patches or []) ++ [
+      (fetchpatch {
+        url = "https://github.com/cth103/openssl/commit/752ff83f31327c91dfd45fbc6cb14e6d9c807e44.patch";
+        sha256 = "0xay54xxl0vjvigaxdfvgykrmlv9cgym6d2cc7acc5blggdzzlqf";
+      })
+    ];
+  });
+in stdenv.mkDerivation rec {
+  pname = "dcpomatic";
+  version = "2.15.183";
+
+  src = fetchFromGitHub {
+    owner = "cth103";
+    repo = "dcpomatic";
+    rev = "v${version}";
+    sha256 = "0srllj5vwnxhc3p3grvf92ymdvlg4z9lx5bbxrbx6l3prkyp2933";
+  };
+
+  patches = [
+    # libdcp's data files are not in a shared /share/ directory.
+    (substitute {
+      src = ./libdcp-path.patch;
+      replacements = [ "--replace" "@LIBDCP@" libdcp ];
+    })
+    # fixes to add correct headers
+    (fetchpatch {
+      url = "https://github.com/cth103/dcpomatic/pull/14/commits/cbcbbc1cf6f6faf18991e92f2e2917fc14a00116.patch";
+      sha256 = "0grdf5jdnbhnlw45f8v301z4gk3k64j3xqifdxfkakankgj3mxfw";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace wscript \
+      --replace "this_version = " "this_version = 'v${version}' #" \
+      --replace "last_version = " "last_version = 'v${version}' #"
+  '';
+
+  wafConfigureFlags = [
+    "--disable-tests"
+
+    # requires lwext4
+    # "--enable-disk"
+  ];
+
+  enableParallelBuilding = true;
+
+  buildInputs = [
+    boost
+    bzip2
+    cairomm
+    curl
+    ffmpeg
+    fontconfig
+    glib
+    gtk2
+    icu
+    leqm-nrt
+    libcxml
+    libdcp
+    libGLU
+    libpng
+    libsamplerate
+    libsndfile
+    libssh
+    libsub
+    libtool
+    libxmlxx
+    libzip
+    nanomsg
+    nettle
+    pangomm
+    rtaudio
+    wxGTK31
+    xmlsec
+  ];
+
+  nativeBuildInputs = [
+    wafHook
+    python3
+    pkg-config
+  ];
+
+  postInstall = ''
+    ln -s ${openssl-cth}/bin/openssl $out/bin/dcpomatic2_openssl
+  '';
+
+  meta = with lib; {
+    description = "Program for converting video, audio and subtitles to Digital Cinema Packages";
+    homepage = "https://dcpomatic.com";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ lukegb ];
+  };
+}
diff --git a/pkgs/applications/video/dcpomatic/libdcp-path.patch b/pkgs/applications/video/dcpomatic/libdcp-path.patch
new file mode 100644
index 000000000000..1160ed2c63b3
--- /dev/null
+++ b/pkgs/applications/video/dcpomatic/libdcp-path.patch
@@ -0,0 +1,26 @@
+diff -r -u dcpomatic-2.15.171-orig/src/lib/cross_linux.cc dcpomatic-2.15.171/src/lib/cross_linux.cc
+--- dcpomatic-2.15.171-orig/src/lib/cross_linux.cc	2021-11-01 16:22:26.429450459 +0000
++++ dcpomatic-2.15.171/src/lib/cross_linux.cc	2021-11-01 16:23:49.198259057 +0000
+@@ -112,20 +112,14 @@
+ boost::filesystem::path
+ xsd_path ()
+ {
+-	if (auto appdir = getenv("APPDIR")) {
+-		return boost::filesystem::path(appdir) / "usr" / "share" / "libdcp" / "xsd";
+-	}
+-	return boost::filesystem::canonical(LINUX_SHARE_PREFIX) / "libdcp" / "xsd";
++	return boost::filesystem::path("@LIBDCP@") / "share" / "libdcp" / "xsd";
+ }
+ 
+ 
+ boost::filesystem::path
+ tags_path ()
+ {
+-	if (auto appdir = getenv("APPDIR")) {
+-		return boost::filesystem::path(appdir) / "usr" / "share" / "libdcp" / "tags";
+-	}
+-	return boost::filesystem::canonical(LINUX_SHARE_PREFIX) / "libdcp" / "tags";
++	return boost::filesystem::path("@LIBDCP@") / "share" / "libdcp" / "tags";
+ }
+ 
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 116290653f7b..6bb87f28e208 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16202,6 +16202,8 @@ with pkgs;
       inherit suidHelper serviceDirectories apparmor;
     };
 
+  dcpomatic = callPackage ../applications/video/dcpomatic { };
+
   dee = callPackage ../development/libraries/dee {
     autoreconfHook = buildPackages.autoreconfHook269;
   };
