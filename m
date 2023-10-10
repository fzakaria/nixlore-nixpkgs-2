From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] minimal-bootstrap.zlib: init at 1.3
Date: Tue, 10 Oct 2023 11:12:07 +0000
Message-ID: <260193.patch.f48719816643@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193/commits/f48719816643544c44588155ced49eb6b5a38c83
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/default.nix       |  6 ++
 .../linux/minimal-bootstrap/zlib/default.nix  | 57 +++++++++++++++++++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/zlib/default.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index e357d5e29877..e691b2d907ae 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -215,6 +215,12 @@ lib.makeScope
       gnutar = gnutar-musl;
     };
 
+    zlib = callPackage ./zlib {
+      gcc = gcc-latest;
+      gnumake = gnumake-musl;
+      gnutar = gnutar-latest;
+    };
+
     inherit (callPackage ./utils.nix { }) derivationWithMeta writeTextFile writeText;
 
     test = kaem.runCommand "minimal-bootstrap-test" {} ''
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/zlib/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/zlib/default.nix
new file mode 100644
index 000000000000..8ce7c877b20a
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/zlib/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, fetchurl
+, bash
+, gcc
+, musl
+, binutils
+, gnumake
+, gnused
+, gnugrep
+, gnutar
+, xz
+}:
+let
+  pname = "zlib";
+  version = "1.3";
+
+  src = fetchurl {
+    url = "https://github.com/madler/zlib/releases/download/v${version}/zlib-${version}.tar.xz";
+    hash = "sha256-ipuiiY4dDXdOymultGJ6EeVYi6hciFEzbrON5GgwUKc=";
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
+    gnutar
+    xz
+  ];
+
+  meta = with lib; {
+    description = "Lossless data-compression library";
+    homepage = "https://zlib.net";
+    license = licenses.zlib;
+    maintainers = teams.minimal-bootstrap.members;
+    platforms = platforms.unix;
+  };
+} ''
+  # Unpack
+  tar xf ${src}
+  cd zlib-${version}
+
+  # Configure
+  export CC=musl-gcc
+  bash ./configure --prefix=$out
+
+  # Build
+  make -j $NIX_BUILD_CORES
+
+  # Install
+  make -j $NIX_BUILD_CORES install
+''
