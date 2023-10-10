From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] minimal-bootstrap.diffutils-static: init at 3.10
Date: Tue, 10 Oct 2023 11:12:17 +0000
Message-ID: <260193.patch.cbd17009bf3a@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/cbd17009bf3a87ff115ccfe2135a5cd80146ddea
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  7 ++
 .../minimal-bootstrap/diffutils/static.nix    | 76 +++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/diffutils/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 30a2a7064cbe..bb4464948a18 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -75,6 +75,12 @@ lib.makeScope
       gnutar = gnutar-musl;
     };
 
+    diffutils-static = callPackage ./diffutils/static.nix {
+      gcc = gcc-latest;
+      gnumake = gnumake-musl;
+      gnutar = gnutar-latest;
+    };
+
     findutils = callPackage ./findutils {
       bash = bash_2_05;
       tinycc = tinycc-musl;
@@ -287,6 +293,7 @@ lib.makeScope
       echo ${coreutils-musl.tests.get-version}
       echo ${coreutils-static.tests.get-version}
       echo ${diffutils.tests.get-version}
+      echo ${diffutils-static.tests.get-version}
       echo ${findutils.tests.get-version}
       echo ${gawk.tests.get-version}
       echo ${gawk-mes.tests.get-version}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/diffutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/diffutils/static.nix
new file mode 100644
index 000000000000..653a5fb042d9
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/diffutils/static.nix
@@ -0,0 +1,76 @@
+{ lib
+, buildPlatform
+, hostPlatform
+, fetchurl
+, bash
+, gcc
+, musl
+, binutils
+, gnumake
+, gnused
+, gnugrep
+, gawk
+, diffutils
+, findutils
+, gnutar
+, xz
+}:
+let
+  pname = "diffutils-static";
+  version = "3.10";
+
+  src = fetchurl {
+    url = "mirror://gnu/diffutils/diffutils-${version}.tar.xz";
+    hash = "sha256-kOXpPMck5OvhLt6A3xY0Bjx6hVaSaFkZv+YLVWyb0J4=";
+  };
+in
+bash.runCommand "${pname}-${version}" {
+  inherit pname version;
+
+  nativeBuildInputs = [
+    gcc
+    musl
+    binutils
+    gnumake
+    gnused
+    gnugrep
+    gawk
+    diffutils
+    findutils
+    gnutar
+    xz
+  ];
+
+  passthru.tests.get-version = result:
+    bash.runCommand "${pname}-get-version-${version}" {} ''
+      ${result}/bin/diff --version
+      mkdir $out
+    '';
+
+  meta = with lib; {
+    description = "Commands for showing the differences between files (diff, cmp, etc.)";
+    homepage = "https://www.gnu.org/software/diffutils/diffutils.html";
+    license = licenses.gpl3Only;
+    maintainers = teams.minimal-bootstrap.members;
+    platforms = platforms.unix;
+  };
+} ''
+  # Unpack
+  tar xf ${src}
+  cd diffutils-${version}
+
+  # Configure
+  bash ./configure \
+    --prefix=$out \
+    --build=${buildPlatform.config} \
+    --host=${hostPlatform.config} \
+    CC=musl-gcc \
+    CFLAGS=-static \
+    ac_cv_path_PR_PROGRAM=pr
+
+  # Build
+  make -j $NIX_BUILD_CORES
+
+  # Install
+  make -j $NIX_BUILD_CORES install
+''
