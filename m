From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fizz: init at 2023.01.23.00
Date: Sun, 29 Jan 2023 12:46:18 +0000
Message-ID: <213360.patch.6c0ac23dc81d@nixpkgs.nixlore.dev>
In-Reply-To: <213360@nixpkgs.nixlore.dev>
References: <213360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213360/commits/6c0ac23dc81d951ad60c51c52cc36a2b9f72ebc5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fizz/default.nix | 66 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/libraries/fizz/default.nix

diff --git a/pkgs/development/libraries/fizz/default.nix b/pkgs/development/libraries/fizz/default.nix
new file mode 100644
index 000000000000..16465bd8d9ea
--- /dev/null
+++ b/pkgs/development/libraries/fizz/default.nix
@@ -0,0 +1,66 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, folly
+, fmt
+, boost
+, openssl
+, glog
+, double-conversion
+, libsodium
+, zlib
+, zstd
+, libevent
+, xz
+, snappy
+, libunwind
+, libiberty
+, jemalloc
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fizz";
+  version = "2023.01.23.00";
+
+  src = fetchFromGitHub {
+    owner = "facebookincubator";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-A0z/sWmqsgooDk+8OrSTJp4AeHJuBRKzWMLu0AwTdpQ=";
+  };
+
+  sourceRoot = "source/fizz";
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    folly
+    fmt
+    boost
+    openssl
+    glog
+    double-conversion
+    libsodium
+    zlib
+    zstd
+    libevent
+    xz
+    snappy
+    libiberty
+    libunwind
+  ] ++ lib.optional stdenv.isLinux jemalloc;
+
+  cmakeFlags = [
+    "-DBUILD_TESTS=OFF"
+    "-DBUILD_EXAMPLES=OFF"
+    "-DBUILD_SHARED_LIBS=ON"
+  ];
+
+  meta = with lib; {
+    description = "C++14 implementation of the TLS-1.3 standard";
+    homepage = "https://github.com/facebookincubator/fizz";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ candyc1oud ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a298bb91ad2..5a893dbb3dee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19512,6 +19512,8 @@ with pkgs;
 
   filter-audio = callPackage ../development/libraries/filter-audio {};
 
+  fizz = callPackage ../development/libraries/fizz { };
+
   filtron = callPackage ../servers/filtron { };
 
   flann = callPackage ../development/libraries/flann { };
