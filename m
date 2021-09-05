From: "Jessica Chen" <jessica.scoltock@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fntsample: init at 5.4
Date: Sun, 05 Sep 2021 17:12:38 +0000
Message-ID: <136798.patch.1c831e5e45e3@nixpkgs.nixlore.dev>
In-Reply-To: <136798@nixpkgs.nixlore.dev>
References: <136798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136798/commits/1c831e5e45e3f6517508a6c62a9199d3257ea10d
X-GitHub-Login: Aegyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/fntsample/default.nix | 51 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/tools/text/fntsample/default.nix

diff --git a/pkgs/tools/text/fntsample/default.nix b/pkgs/tools/text/fntsample/default.nix
new file mode 100644
index 000000000000..37297f091be2
--- /dev/null
+++ b/pkgs/tools/text/fntsample/default.nix
@@ -0,0 +1,51 @@
+{ lib, stdenv, fetchurl, fetchFromGitHub, cmake, pkg-config
+, cairo, fontconfig, freetype, glib, pango
+, makeWrapper, perlPackages
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fntsample";
+  version = "5.4";
+
+  src = fetchFromGitHub {
+    owner = "eugmes";
+    repo = pname;
+    rev = "release/${version}";
+    sha256 = "0pcqqdriv6hq64zrqd9vhdd9p2vhimjnajcxdz10qnqgrkmm751v";
+  };
+
+  blocks = fetchurl {
+    url = "https://www.unicode.org/Public/13.0.0/ucd/Blocks.txt";
+    sha256 = "17y1sr17jvjpgvmv15dc9kfazabkrpga3mw8yl99q6ngkxm2pa41";
+  };
+
+  cmakeFlags = [
+    "-DUNICODE_BLOCKS=${blocks.outPath}"
+  ];
+
+  outputs = [ "out" "man" ];
+  nativeBuildInputs = [ cmake pkg-config makeWrapper ];
+  buildInputs = [ cairo fontconfig freetype glib pango perlPackages.perl ];
+
+  postFixup = ''
+    for cmd in pdfoutline pdf-extract-outline; do
+      wrapProgram "$out/bin/$cmd" \
+        --prefix PERL5LIB : "${perlPackages.makePerlPath (
+          with perlPackages; [
+            PDFAPI2
+            libintlperl
+            ListMoreUtils
+            ExporterTiny
+          ]
+        )}"
+    done
+  '';
+
+  meta = with lib; {
+    description = "PDF and PostScript font samples generator";
+    homepage = "https://github.com/eugmes/fntsample";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ aegyo ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 618ec5cdddae..93be0e71d479 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1554,6 +1554,8 @@ with pkgs;
 
   flood = nodePackages.flood;
 
+  fntsample = callPackage ../tools/text/fntsample { };
+
   fxlinuxprintutil = callPackage ../tools/misc/fxlinuxprintutil { };
 
   genann = callPackage ../development/libraries/genann { };
