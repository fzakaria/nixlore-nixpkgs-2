From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] libcupsfilters: init at 2.0b2
Date: Thu, 19 Jan 2023 17:17:46 +0000
Message-ID: <211615.patch.c9464c9a4c3a@nixpkgs.nixlore.dev>
In-Reply-To: <211615@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615/commits/c9464c9a4c3ae8ed75d92988f6908dc80bc5ac7e
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cups/libcupsfilters-darwin-execvpe.patch  | 13 +++
 .../cups/libcupsfilters-syntax-error.patch    | 19 ++++
 pkgs/misc/cups/libcupsfilters.nix             | 97 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 131 insertions(+)
 create mode 100644 pkgs/misc/cups/libcupsfilters-darwin-execvpe.patch
 create mode 100644 pkgs/misc/cups/libcupsfilters-syntax-error.patch
 create mode 100644 pkgs/misc/cups/libcupsfilters.nix

diff --git a/pkgs/misc/cups/libcupsfilters-darwin-execvpe.patch b/pkgs/misc/cups/libcupsfilters-darwin-execvpe.patch
new file mode 100644
index 000000000000..306f12cd4218
--- /dev/null
+++ b/pkgs/misc/cups/libcupsfilters-darwin-execvpe.patch
@@ -0,0 +1,13 @@
+--- a/cupsfilters/ghostscript.c	1970-01-01 01:00:01.000000000 +0100
++++ b/cupsfilters/ghostscript.c	2023-02-11 00:28:19.849126731 +0100
+@@ -613,7 +613,9 @@
+     }
+ 
+     // Execute Ghostscript command line ...
+-    execvpe(filename, gsargv, envp);
++    extern char **environ;
++    environ = envp;
++    execvp(filename, gsargv);
+     if (log) log(ld, CF_LOGLEVEL_ERROR,
+ 		 "cfFilterGhostscript: Unable to launch Ghostscript: %s: %s",
+ 		 filename, strerror(errno));
diff --git a/pkgs/misc/cups/libcupsfilters-syntax-error.patch b/pkgs/misc/cups/libcupsfilters-syntax-error.patch
new file mode 100644
index 000000000000..3a5c298a5e7c
--- /dev/null
+++ b/pkgs/misc/cups/libcupsfilters-syntax-error.patch
@@ -0,0 +1,19 @@
+--- a/cupsfilters/bannertopdf.c	1970-01-01 01:00:01.000000000 +0100
++++ b/cupsfilters/bannertopdf.c	2023-02-11 00:27:27.238967776 +0100
+@@ -797,14 +797,14 @@
+   if (fstat(fileno(s), &st) < 0)
+   {
+     if (log)
+-      log(ld, CF_LOGLEVEL_ERROR, "cfFilterBannerToPDF: Cannot fstat(): %s\n", , strerror(errno));
++      log(ld, CF_LOGLEVEL_ERROR, "cfFilterBannerToPDF: Cannot fstat(): %s\n", strerror(errno));
+     return (1);
+   }
+   fseek(s, 0L, SEEK_SET);
+   if ((buf = malloc(st.st_size + 1)) == NULL)
+   {
+     if (log)
+-      log(ld, CF_LOGLEVEL_ERROR, "cfFilterBannerToPDF: Cannot malloc(): %s\n", , strerror(errno));
++      log(ld, CF_LOGLEVEL_ERROR, "cfFilterBannerToPDF: Cannot malloc(): %s\n", strerror(errno));
+     return (1);
+   }
+   size_t nbytes = fread(buf, 1, st.st_size, s);
diff --git a/pkgs/misc/cups/libcupsfilters.nix b/pkgs/misc/cups/libcupsfilters.nix
new file mode 100644
index 000000000000..8709198dfdfc
--- /dev/null
+++ b/pkgs/misc/cups/libcupsfilters.nix
@@ -0,0 +1,97 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, cups
+, dejavu_fonts
+, dbus
+, freetype
+, fontconfig
+, ghostscript
+, lcms2
+, libexif
+, libjpeg
+, libpng
+, libtiff
+, pkg-config
+, poppler_utils
+, mupdf
+, poppler
+, qpdf
+, withAvahi ? true
+, avahi
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libcupsfilters";
+  version = "2.0b2";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "libcupsfilters";
+    rev = version;
+    hash = "sha256-jQtBuq3psdSw2UzMtj+wnxguAFPuXWNgSy1Awq5rkFs=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [
+    cups
+    libexif
+    libjpeg
+    libpng
+    libtiff
+    lcms2
+    freetype
+    fontconfig
+    qpdf
+    poppler
+    dbus
+    ghostscript
+    mupdf # used for mutool
+  ] ++ lib.optionals withAvahi [ avahi ];
+
+  configureFlags = [
+    "--with-mutool-path=${lib.getBin mupdf}/bin/mutool"
+    "--with-gs-path=${lib.getBin ghostscript}/bin/gs"
+    "--with-ippfind-path=${lib.getBin cups}/bin/ippfind"
+    "--with-shell=${stdenv.shell}"
+    "--with-test-font-path=${dejavu_fonts}/share/fonts/truetype/DejaVuSans.ttf"
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+  ] ++ lib.optionals (!withAvahi) [ "--disable-avahi" ];
+
+  patches = [
+    # Patch upstream syntax error when !HAVE_OPEN_MEMSTREAM (on darwin)
+    ./libcupsfilters-syntax-error.patch
+  ] ++ lib.optionals (stdenv.hostPlatform.libc != "glibc") [
+    # execvpe is a GNU extension
+    ./libcupsfilters-darwin-execvpe.patch
+  ];
+
+  makeFlags = [
+    "CUPS_SERVERBIN=$(out)/lib/cups"
+    "CUPS_DATADIR=$(out)/share/cups"
+    "CUPS_SERVERROOT=$(out)/etc/cups"
+  ];
+
+  postConfigure = ''
+    # Ensure that bannertopdf can find the PDF templates in
+    # $out. (By default, it assumes that cups and cups-filters are
+    # installed in the same prefix.)
+    substituteInPlace config.h --replace ${cups.out}/share/cups/data $out/share/cups/data
+  '';
+
+  doCheck = true;
+
+  meta =
+    let homepage = "https://github.com/OpenPrinting/libcupsfilters";
+    in with lib; {
+      description = "Support library for filter functions";
+      inherit homepage;
+      changelog = "${homepage}/releases/tag/${version}";
+      license = licenses.asl20;
+      maintainers = with maintainers; [ tmarkus ];
+      platforms = platforms.unix;
+    };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0132cc4bbc9c..d1ca99142562 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37389,6 +37389,8 @@ with pkgs;
 
   cups-filters = callPackage ../misc/cups/filters.nix { };
 
+  libcupsfilters = callPackage ../misc/cups/libcupsfilters.nix { };
+
   cups-pk-helper = callPackage ../misc/cups/cups-pk-helper.nix { };
 
   cups-kyocera = callPackage ../misc/cups/drivers/kyocera {};
