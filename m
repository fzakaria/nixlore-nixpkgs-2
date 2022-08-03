From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skipfish: init at 2.10b
Date: Wed, 03 Aug 2022 10:39:23 +0000
Message-ID: <184990.patch.21c02aa360bc@nixpkgs.nixlore.dev>
In-Reply-To: <184990@nixpkgs.nixlore.dev>
References: <184990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184990/commits/21c02aa360bc5f649c0bf2cd54f78accbe74651d
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../security/skipfish/absolute-paths.patch    | 49 +++++++++++++++
 pkgs/tools/security/skipfish/default.nix      | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 110 insertions(+)
 create mode 100644 pkgs/tools/security/skipfish/absolute-paths.patch
 create mode 100644 pkgs/tools/security/skipfish/default.nix

diff --git a/pkgs/tools/security/skipfish/absolute-paths.patch b/pkgs/tools/security/skipfish/absolute-paths.patch
new file mode 100644
index 000000000000..e33d873a4417
--- /dev/null
+++ b/pkgs/tools/security/skipfish/absolute-paths.patch
@@ -0,0 +1,49 @@
+--- a/src/config.h 2012-09-01 07:53:25.000000000 +0200
++++ b/src/config.h 2012-09-05 09:08:37.099387176 +0200
+@@ -35,10 +35,10 @@
+ 
+ /* Default paths to runtime files: */
+ 
+-#define ASSETS_DIR              "assets"
++#define ASSETS_DIR              "@out@/share/skipfish/assets"
+ 
+ /* Default signature file */
+-#define SIG_FILE                "signatures/signatures.conf"
++#define SIG_FILE                "@out@/share/skipfish/signatures/signatures.conf"
+ 
+ /* Various default settings for HTTP client (cmdline override): */
+
+
+--- a/signatures/signatures.conf 2012-09-01 07:53:25.000000000 +0200
++++ b/signatures/signatures.conf 2012-09-05 09:09:10.027968510 +0200
+@@ -6,23 +6,23 @@
+ # The mime signatures warn about server responses that have an interesting
+ # mime. For example anything that is presented as php-source will likely
+ # be interesting
+-include signatures/mime.sigs
++include @out@/share/skipfish/signatures/mime.sigs
+ 
+ # The files signature will use the content to determine if a response
+ # is an interesting file. For example, a SVN file.
+-include signatures/files.sigs
++include @out@/share/skipfish/signatures/files.sigs
+ 
+ # The messages signatures look for interesting server messages. Most
+ # are based on errors, such as caused by incorrect SQL queries or PHP
+ # execution failures.
+-include signatures/messages.sigs
++include @out@/share/skipfish/signatures/messages.sigs
+ 
+ # The apps signatures will help to find pages and applications who's
+ # functionality is a security risk by default. For example, phpinfo()
+ # pages that leak information or CMS admin interfaces.
+-include signatures/apps.sigs
++include @out@/share/skipfish/signatures/apps.sigs
+ 
+ # Context signatures are linked to injection tests. They look for strings
+ # that are relevant to the current injection test and help to highlight
+ # potential vulnerabilities.
+-include signatures/context.sigs
++include @out@/share/skipfish/signatures/context.sigs
+
+  
diff --git a/pkgs/tools/security/skipfish/default.nix b/pkgs/tools/security/skipfish/default.nix
new file mode 100644
index 000000000000..b00158b7bfab
--- /dev/null
+++ b/pkgs/tools/security/skipfish/default.nix
@@ -0,0 +1,59 @@
+{ lib, stdenv, fetchurl, fetchpatch, openssl, pcre, libidn, zlib }:
+
+stdenv.mkDerivation rec {
+  pname = "skipfish";
+  version = "2.10b";
+
+  src = fetchurl {
+    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/skipfish/skipfish-${version}.tgz";
+    sha256 = "17ia6p2q4v6j9achq47lnwkn29j3v4l75sj616brn7rz06fvqkqs";
+  };
+
+  patches = [
+    # Provide absolute store paths to data files
+    ./absolute-paths.patch
+
+    # Fix compilation for modern openssl
+    # https://gitlab.com/kalilinux/packages/skipfish/-/blob/903a0457ee029d3401c515120efae6fe0dcddfa1/debian/patches/Fix-for-openssl-1.1.patch
+    (fetchpatch {
+      url = "https://gitlab.com/kalilinux/packages/skipfish/-/raw/903a0457ee029d3401c515120efae6fe0dcddfa1/debian/patches/Fix-for-openssl-1.1.patch";
+      sha256 = "0cgx7qnfyrf6sc3b6186nrqmssqcl7kf33xblxgmcipzr073r6r2";
+    })
+    # https://gitlab.com/kalilinux/packages/skipfish/-/blob/903a0457ee029d3401c515120efae6fe0dcddfa1/debian/patches/Fix-broken-ciphersuite-evaluation-for-newer-OpenSSLs.patch
+    (fetchpatch {
+      url = "https://gitlab.com/kalilinux/packages/skipfish/-/raw/903a0457ee029d3401c515120efae6fe0dcddfa1/debian/patches/Fix-broken-ciphersuite-evaluation-for-newer-OpenSSLs.patch";
+      sha256 = "1jqj31v8iw638jgs38l1gmh8iyml8bp2fjcn4yips6dq49vgndf1";
+    })
+  ];
+
+  postPatch = ''
+    substituteAllInPlace src/config.h
+    substituteAllInPlace signatures/signatures.conf
+    substituteInPlace signatures/signatures.conf \
+      --replace "include signatures" "include $out/share/skipfish/signatures"
+  '';
+
+  buildInputs = [
+    openssl
+    pcre
+    libidn
+    zlib
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  installPhase = ''
+    install -Dm755 skipfish $out/bin/skipfish
+    install -Dm755 tools/sfscandiff $out/bin/sfscandiff
+    mkdir -p $out/share/skipfish
+    cp -r assets doc signatures config $out/share/skipfish
+  '';
+
+  meta = with lib; {
+    description = "Fully automated, active web application security reconnaissance tool";
+    homepage = "https://code.google.com/archive/p/skipfish/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ emilytrau ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b942c9368456..6855abc9e362 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10686,6 +10686,8 @@ with pkgs;
 
   skippy-xd = callPackage ../tools/X11/skippy-xd {};
 
+  skipfish = callPackage ../tools/security/skipfish { };
+
   sks = callPackage ../servers/sks {
     ocamlPackages = ocaml-ng.ocamlPackages_4_12;
   };
