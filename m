From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] minimal-bootstrap.gnum4: init at 1.4.19
Date: Tue, 10 Oct 2023 11:12:09 +0000
Message-ID: <260193.patch.3f3a85b56554@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/3f3a85b5655453a692c5ec1b6a661f7856f5cfa0
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  7 ++
 .../linux/minimal-bootstrap/gnum4/default.nix | 75 +++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gnum4/default.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index 7815458043ed..e58f9a3e516a 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -120,6 +120,12 @@ lib.makeScope
       tinycc = tinycc-mes;
     };
 
+    gnum4 = callPackage ./gnum4 {
+      gcc = gcc-latest;
+      gnumake = gnumake-musl;
+      gnutar = gnutar-latest;
+    };
+
     gnumake = callPackage ./gnumake { tinycc = tinycc-mes; };
 
     gnumake-musl = callPackage ./gnumake/musl.nix {
@@ -246,6 +252,7 @@ lib.makeScope
       echo ${gcc8.tests.hello-world}
       echo ${gcc-latest.tests.hello-world}
       echo ${gnugrep.tests.get-version}
+      echo ${gnum4.tests.get-version}
       echo ${gnused.tests.get-version}
       echo ${gnused-mes.tests.get-version}
       echo ${gnutar.tests.get-version}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnum4/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnum4/default.nix
new file mode 100644
index 000000000000..95f8022068ac
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnum4/default.nix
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
+, xz
+}:
+let
+  pname = "gnum4";
+  version = "1.4.19";
+
+  src = fetchurl {
+    url = "mirror://gnu/m4/m4-${version}.tar.xz";
+    hash = "sha256-Y67eXG0zttmxNRHNC+LKwEby5w/QoHqpVzoEqCeDr5Y=";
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
+      ${result}/bin/m4 --version
+      mkdir $out
+    '';
+
+  meta = with lib; {
+    description = "GNU M4, a macro processor";
+    homepage = "https://www.gnu.org/software/m4/";
+    license = licenses.gpl3Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    platforms = platforms.unix;
+    mainProgram = "m4";
+  };
+} ''
+  # Unpack
+  tar xf ${src}
+  cd m4-${version}
+
+  # Configure
+  bash ./configure \
+    --prefix=$out \
+    --build=${buildPlatform.config} \
+    --host=${hostPlatform.config} \
+    CC=musl-gcc
+
+  # Build
+  make -j $NIX_BUILD_CORES
+
+  # Install
+  make -j $NIX_BUILD_CORES install
+''
