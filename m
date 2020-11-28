From: "Raghav Sood" <r@raghavsood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libmicrohttpd: support for multiple versions
Date: Sat, 28 Nov 2020 16:35:11 +0000
Message-ID: <105242.patch.55da29694ceb@nixpkgs.nixlore.dev>
In-Reply-To: <105242@nixpkgs.nixlore.dev>
References: <105242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105242/commits/55da29694ceb4f88675003f41594289706900065
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libmicrohttpd/0.9.70.nix        | 10 +++++
 .../libraries/libmicrohttpd/0.9.71.nix        | 10 +++++
 .../libraries/libmicrohttpd/default.nix       | 39 -------------------
 .../libraries/libmicrohttpd/generic.nix       | 34 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 5 files changed, 57 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/development/libraries/libmicrohttpd/0.9.70.nix
 create mode 100644 pkgs/development/libraries/libmicrohttpd/0.9.71.nix
 delete mode 100644 pkgs/development/libraries/libmicrohttpd/default.nix
 create mode 100644 pkgs/development/libraries/libmicrohttpd/generic.nix

diff --git a/pkgs/development/libraries/libmicrohttpd/0.9.70.nix b/pkgs/development/libraries/libmicrohttpd/0.9.70.nix
new file mode 100644
index 000000000000..1cd04b0b2777
--- /dev/null
+++ b/pkgs/development/libraries/libmicrohttpd/0.9.70.nix
@@ -0,0 +1,10 @@
+{ stdenv, callPackage, fetchurl }:
+
+callPackage ./generic.nix ( rec {
+  version = "0.9.70";
+
+  src = fetchurl {
+    url = "mirror://gnu/libmicrohttpd/libmicrohttpd-${version}.tar.gz";
+    sha256 = "01vkjy89b1ylmh22dy5yza2r414nfwcfixxh3v29nvzrjv9s7l4h";
+  };
+})
diff --git a/pkgs/development/libraries/libmicrohttpd/0.9.71.nix b/pkgs/development/libraries/libmicrohttpd/0.9.71.nix
new file mode 100644
index 000000000000..74bd6cce42c4
--- /dev/null
+++ b/pkgs/development/libraries/libmicrohttpd/0.9.71.nix
@@ -0,0 +1,10 @@
+{ stdenv, callPackage, fetchurl }:
+
+callPackage ./generic.nix ( rec {
+  version = "0.9.71";
+
+  src = fetchurl {
+    url = "mirror://gnu/libmicrohttpd/libmicrohttpd-${version}.tar.gz";
+    sha256 = "10mii4mifmfs3v7kgciqml7f0fj7ljp0sngrx64pnwmgbzl4bx78";
+  };
+})
diff --git a/pkgs/development/libraries/libmicrohttpd/default.nix b/pkgs/development/libraries/libmicrohttpd/default.nix
deleted file mode 100644
index 4a7a228150ce..000000000000
--- a/pkgs/development/libraries/libmicrohttpd/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv, fetchurl, libgcrypt, curl, gnutls, pkgconfig, libiconv, libintl }:
-
-stdenv.mkDerivation rec {
-  pname = "libmicrohttpd";
-  version = "0.9.71";
-
-  src = fetchurl {
-    url = "mirror://gnu/libmicrohttpd/${pname}-${version}.tar.gz";
-    sha256 = "10mii4mifmfs3v7kgciqml7f0fj7ljp0sngrx64pnwmgbzl4bx78";
-  };
-
-  outputs = [ "out" "dev" "devdoc" "info" ];
-  nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ libgcrypt curl gnutls libiconv libintl ];
-
-  preCheck = ''
-    # Since `localhost' can't be resolved in a chroot, work around it.
-    sed -ie 's/localhost/127.0.0.1/g' src/test*/*.[ch]
-  '';
-
-  # Disabled because the tests can time-out.
-  doCheck = false;
-
-  meta = with stdenv.lib; {
-    description = "Embeddable HTTP server library";
-
-    longDescription = ''
-      GNU libmicrohttpd is a small C library that is supposed to make
-      it easy to run an HTTP server as part of another application.
-    '';
-
-    license = licenses.lgpl2Plus;
-
-    homepage = "https://www.gnu.org/software/libmicrohttpd/";
-
-    maintainers = with maintainers; [ eelco vrthra fpletz ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/libmicrohttpd/generic.nix b/pkgs/development/libraries/libmicrohttpd/generic.nix
new file mode 100644
index 000000000000..9b817f21b94c
--- /dev/null
+++ b/pkgs/development/libraries/libmicrohttpd/generic.nix
@@ -0,0 +1,34 @@
+{ stdenv, libgcrypt, curl, gnutls, pkgconfig, libiconv, libintl, version, src }:
+
+stdenv.mkDerivation rec {
+  pname = "libmicrohttpd";
+  inherit version src;
+
+  outputs = [ "out" "dev" "devdoc" "info" ];
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ libgcrypt curl gnutls libiconv libintl ];
+
+  preCheck = ''
+    # Since `localhost' can't be resolved in a chroot, work around it.
+    sed -ie 's/localhost/127.0.0.1/g' src/test*/*.[ch]
+  '';
+
+  # Disabled because the tests can time-out.
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Embeddable HTTP server library";
+
+    longDescription = ''
+      GNU libmicrohttpd is a small C library that is supposed to make
+      it easy to run an HTTP server as part of another application.
+    '';
+
+    license = licenses.lgpl2Plus;
+
+    homepage = "https://www.gnu.org/software/libmicrohttpd/";
+
+    maintainers = with maintainers; [ eelco vrthra fpletz ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4266d1332ea..946628fb5fbe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14289,7 +14289,9 @@ in
 
   libmemcached = callPackage ../development/libraries/libmemcached { };
 
-  libmicrohttpd = callPackage ../development/libraries/libmicrohttpd { };
+  libmicrohttpd_0_9_70 = callPackage ../development/libraries/libmicrohttpd/0.9.70.nix { };
+  libmicrohttpd_0_9_71 = callPackage ../development/libraries/libmicrohttpd/0.9.71.nix { };
+  libmicrohttpd = libmicrohttpd_0_9_71;
 
   libmikmod = callPackage ../development/libraries/libmikmod {
     inherit (darwin.apple_sdk.frameworks) CoreAudio;
