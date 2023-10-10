From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] minimal-bootstrap.gnupatch-static: init at 2.7
Date: Tue, 10 Oct 2023 11:12:20 +0000
Message-ID: <260193.patch.9aa02922276a@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/9aa02922276a1b60be35f919bd8463aa6c63986c
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  7 ++
 .../minimal-bootstrap/gnupatch/static.nix     | 76 +++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/gnupatch/static.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index db1cb57d7613..8f57d77d4eb9 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -187,6 +187,12 @@ lib.makeScope
 
     gnupatch = callPackage ./gnupatch { tinycc = tinycc-mes; };
 
+    gnupatch-static = callPackage ./gnupatch/static.nix {
+      gcc = gcc-latest;
+      gnumake = gnumake-musl;
+      gnutar = gnutar-latest;
+    };
+
     gnused = callPackage ./gnused {
       bash = bash_2_05;
       tinycc = tinycc-musl;
@@ -321,6 +327,7 @@ lib.makeScope
       echo ${gnum4.tests.get-version}
       echo ${gnumake-musl.tests.get-version}
       echo ${gnumake-static.tests.get-version}
+      echo ${gnupatch-static.tests.get-version}
       echo ${gnused.tests.get-version}
       echo ${gnused-mes.tests.get-version}
       echo ${gnused-static.tests.get-version}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/static.nix
new file mode 100644
index 000000000000..8d275d3075da
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/static.nix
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
+  pname = "gnupatch-static";
+  version = "2.7";
+
+  src = fetchurl {
+    url = "mirror://gnu/patch/patch-${version}.tar.xz";
+    hash = "sha256-XCyR/kFUKWISbwvhUKpPo0lIXPLtwMfqfbwky4FxEa4=";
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
+      ${result}/bin/patch --version
+      mkdir $out
+    '';
+
+  meta = with lib; {
+    description = "GNU Patch, a program to apply differences to files";
+    homepage = "https://www.gnu.org/software/patch";
+    license = licenses.gpl3Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    mainProgram = "patch";
+    platforms = platforms.unix;
+  };
+} ''
+  # Unpack
+  tar xf ${src}
+  cd patch-${version}
+
+  # Configure
+  bash ./configure \
+    --prefix=$out \
+    --build=${buildPlatform.config} \
+    --host=${hostPlatform.config} \
+    CC=musl-gcc \
+    CFLAGS=-static
+
+  # Build
+  make -j $NIX_BUILD_CORES
+
+  # Install
+  make -j $NIX_BUILD_CORES install
+''
