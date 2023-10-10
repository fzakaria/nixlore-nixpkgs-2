From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] minimal-bootstrap.patchelf-static: init at 0.18.0
Date: Tue, 10 Oct 2023 11:12:23 +0000
Message-ID: <260193.patch.643525c366fd@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/643525c366fdedaefb5a1c029a5ac777cc156b96
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  7 ++
 .../minimal-bootstrap/patchelf/static.nix     | 75 +++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 2f03beac41f3..9c1bf41df3a9 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -280,6 +280,12 @@ lib.makeScope
       gnumake = gnumake-musl;
     };
 
+    patchelf-static = callPackage ./patchelf/static.nix {
+      gcc = gcc-latest;
+      gnumake = gnumake-musl;
+      gnutar = gnutar-latest;
+    };
+
     python = callPackage ./python {
       gcc = gcc-latest;
       gnumake = gnumake-musl;
@@ -353,6 +359,7 @@ lib.makeScope
       echo ${heirloom.tests.get-version}
       echo ${mes.compiler.tests.get-version}
       echo ${musl.tests.hello-world}
+      echo ${patchelf-static.tests.get-version}
       echo ${python.tests.get-version}
       echo ${tinycc-mes.compiler.tests.chain}
       echo ${tinycc-musl.compiler.tests.hello-world}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix
new file mode 100644
index 000000000000..f4129c485a9c
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/patchelf/static.nix
@@ -0,0 +1,75 @@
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
+, gzip
+}:
+let
+  pname = "patchelf-static";
+  version = "0.18.0";
+
+  src = fetchurl {
+    url = "https://github.com/NixOS/patchelf/releases/download/${version}/patchelf-${version}.tar.gz";
+    sha256 = "sha256-ZN4Q5Ma4uDedt+h/WAMPM26nR8BRXzgRMugQ2/hKhuc=";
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
+    gzip
+  ];
+
+  passthru.tests.get-version = result:
+    bash.runCommand "${pname}-get-version-${version}" {} ''
+      ${result}/bin/patchelf --version
+      mkdir $out
+    '';
+
+  meta = with lib; {
+    description = "A small utility to modify the dynamic linker and RPATH of ELF executables";
+    homepage = "https://github.com/NixOS/patchelf";
+    license = licenses.gpl3Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    platforms = platforms.unix;
+  };
+} ''
+  # Unpack
+  tar xf ${src}
+  cd patchelf-${version}
+
+  # Configure
+  bash ./configure \
+    --prefix=$out \
+    --build=${buildPlatform.config} \
+    --host=${hostPlatform.config} \
+    CC=musl-gcc \
+    CXXFLAGS=-static
+
+  # Build
+  make -j $NIX_BUILD_CORES
+
+  # Install
+  make -j $NIX_BUILD_CORES install-strip
+''
