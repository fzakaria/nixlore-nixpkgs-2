From: "Tom Repetti" <trepetti@cs.columbia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ujprog: init at 3.0.92
Date: Mon, 17 Aug 2020 23:16:55 +0000
Message-ID: <95720.patch.e2d2541bc13e@nixpkgs.nixlore.dev>
In-Reply-To: <95720@nixpkgs.nixlore.dev>
References: <95720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95720/commits/e2d2541bc13ee1e926a081fbb42caa75de20a6a2
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/misc/ujprog/default.nix | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/tools/misc/ujprog/default.nix

diff --git a/pkgs/development/tools/misc/ujprog/default.nix b/pkgs/development/tools/misc/ujprog/default.nix
new file mode 100644
index 000000000000..2196b2e68357
--- /dev/null
+++ b/pkgs/development/tools/misc/ujprog/default.nix
@@ -0,0 +1,51 @@
+{ stdenv
+, fetchFromGitHub
+, pkgconfig
+, libftdi
+, libusb-compat-0_1
+}:
+
+stdenv.mkDerivation {
+  name = "ujprog";
+  version = "3.0.92";
+
+  src = fetchFromGitHub {
+    owner = "f32c";
+    repo = "tools";
+    rev = "0698352b0e912caa9b8371b8f692e19aac547a69";
+    sha256 = "05gqvhg2yydvkfhzfr1kxr89amfzyvrnvx2pgnzi7qb2wljsj21a";
+  };
+
+  nativeBuildInputs = [
+    pkgconfig
+  ];
+
+  buildInputs = [
+    libftdi
+    libusb-compat-0_1
+  ];
+
+  # The Mac OS X Makefile is more portable and better suited to NixOS across all platforms because,
+  # unlike the Linux Makefile, it does not rely on explicit /usr/lib* library paths.
+  unpackPhase = ''
+    cp $src/ujprog/Makefile.osx Makefile
+    cp $src/ujprog/ujprog.c .
+  '';
+
+  buildPhase = ''
+    make ujprog
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ujprog $out/bin/ujprog
+  '';
+
+  meta = with stdenv.lib; {
+    description = "JTAG Programmer for the ULX3S and ULX2S open hardware FPGA development boards.";
+    homepage = "https://github.com/f32c/tools";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ trepetti ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c6d61f7099a..7a5b96c36701 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11415,6 +11415,8 @@ in
 
   uisp = callPackage ../development/tools/misc/uisp { };
 
+  ujprog = callPackage ../development/tools/misc/ujprog { };
+
   uncrustify = callPackage ../development/tools/misc/uncrustify { };
 
   universal-ctags = callPackage ../development/tools/misc/universal-ctags { };
