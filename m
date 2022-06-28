From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gridsite: init at unstable-2018-12-13
Date: Tue, 28 Jun 2022 10:48:16 +0000
Message-ID: <179438.patch.60646178e513@nixpkgs.nixlore.dev>
In-Reply-To: <179438@nixpkgs.nixlore.dev>
References: <179438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179438/commits/60646178e51331f2c53be3359298f95acd0d1830
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/gridsite/default.nix  | 59 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/misc/gridsite/default.nix

diff --git a/pkgs/misc/gridsite/default.nix b/pkgs/misc/gridsite/default.nix
new file mode 100644
index 000000000000..132c0dbc240e
--- /dev/null
+++ b/pkgs/misc/gridsite/default.nix
@@ -0,0 +1,59 @@
+{ lib, stdenv, fetchFromGitHub
+, perl, doxygen, plantuml, libtool, gsoap, pkg-config
+, canl-c, libkrb5, curl, apr, apacheHttpd, aprutil, zlib
+, openssl, libxml2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gridsite";
+  version = "unstable-2018-12-13";
+
+  src = fetchFromGitHub {
+    owner = "CESNET";
+    repo = "gridsite";
+    rev = "12d6a775570cdb6b405f0f7d40784819a531cc4f";
+    sha256 = "sha256-1oAW/rTXynnogvG2ttiBJ1rpgK2t527//qtAMCK27/s";
+  };
+
+  postPatch = ''
+    patchShebangs src/roffit
+  '';
+
+  nativeBuildInputs = [ perl doxygen plantuml libtool gsoap pkg-config ];
+  buildInputs = [ canl-c libkrb5 curl apr apacheHttpd aprutil gsoap zlib ];
+  propagatedBuildInputs = [ openssl libxml2 ];
+
+  preBuild = ''
+    cd src
+
+    # gsoap is built statically in nixpkgs so --static needs to be included in the pkg-config call
+    makeFlagsArray+=(
+      "GSOAPSSL_LIBS=$(pkg-config gsoapssl --libs --static)"
+    )
+  '';
+
+  makeFlags = [
+    "prefix=$(out)"
+    "GSOAPDIR=${gsoap}"
+  ];
+
+  postInstall = ''
+    moveToOutput sbin "$cgi"
+    moveToOutput lib "$lib"
+  '';
+
+  outputs = [ "out" "cgi" "lib" "dev" "doc" "man" ];
+
+  meta = with lib; {
+    description = "Grid Security for the Web";
+    longDescription = ''
+      GridSite was originally a web application developed for managing and formatting the content of http://www.gridpp.ac.uk.
+      It has since grown into a set of extensions to the Apache web server and a toolkit for Grid credentials, GACL access control lists and HTTP(S) protocol operations.
+      Useful tools include the shell utility urlencode, which may be used to url encode any shell variable. This is perfect for shell scripting with curl or wget.
+    '';
+    homepage = "https://github.com/CESNET/gridsite";
+    license = with licenses; [ asl20 bsd3 ];
+    maintainers = with maintainers; [ dandellion ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a81ab88e621..980a125233c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34303,6 +34303,8 @@ with pkgs;
 
   gowitness = callPackage ../tools/security/gowitness { };
 
+  gridsite = callPackage ../misc/gridsite { };
+
   guetzli = callPackage ../applications/graphics/guetzli { };
 
   gummi = callPackage ../applications/misc/gummi { };
