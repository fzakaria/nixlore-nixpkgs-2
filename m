From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libmongocrypt: init at 1.7.4
Date: Fri, 28 Apr 2023 16:19:43 +0000
Message-ID: <228753.patch.88ae8974f11b@nixpkgs.nixlore.dev>
In-Reply-To: <228753@nixpkgs.nixlore.dev>
References: <228753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228753/commits/88ae8974f11bf84d6f681e8dbe1dacca93220e05
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libmongocrypt/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/libraries/libmongocrypt/default.nix

diff --git a/pkgs/development/libraries/libmongocrypt/default.nix b/pkgs/development/libraries/libmongocrypt/default.nix
new file mode 100644
index 000000000000..bfa0a4236b47
--- /dev/null
+++ b/pkgs/development/libraries/libmongocrypt/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, lib, fetchFromGitHub, fetchpatch, cmake, pkg-config, mongoc, openssl }:
+stdenv.mkDerivation rec {
+  pname = "libmongocrypt";
+  version = "1.7.4";
+
+  src = fetchFromGitHub {
+    owner = "mongodb";
+    repo = pname;
+    rev = version;
+    hash = "sha256-I4KG2BHAovin9EaF8lNzJzucARvi0Qptz5Y9gTt3WkE=";
+  };
+
+  patches = [
+    # fix pkg-config files
+    # submitted upstream: https://github.com/mongodb/libmongocrypt/pull/634
+    (fetchpatch {
+      url = "https://github.com/mongodb/libmongocrypt/commit/5514cf0a366c4d0dc1b0f2a62201f0f1161054da.diff";
+      hash = "sha256-eMSn6MRnc3yKfU2u/Bg3juWiupDzY1DUGi1/HSRftIs=";
+    })
+  ];
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ mongoc openssl ];
+
+  cmakeFlags = [
+    # all three of these are required to use system libbson
+    "-DUSE_SHARED_LIBBSON=ON"
+    "-DMONGOCRYPT_MONGOC_DIR=USE-SYSTEM"
+    "-DENABLE_ONLINE_TESTS=OFF"
+
+    # this pulls in a library we don't have
+    "-DMONGOCRYPT_ENABLE_DECIMAL128=OFF"
+
+    # this avoids a dependency on Python
+    "-DBUILD_VERSION=${version}"
+  ];
+
+  meta = with lib; {
+    description = "Required C library for client-side and queryable encryption in MongoDB";
+    homepage = "https://github.com/mongodb/libmongocrypt";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2397c4ce5db..0d37445a0205 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9644,6 +9644,8 @@ with pkgs;
 
   libmongo-client = callPackage ../development/libraries/libmongo-client { };
 
+  libmongocrypt = callPackage ../development/libraries/libmongocrypt { };
+
   libmesode = callPackage ../development/libraries/libmesode { };
 
   libmsym = callPackage ../development/libraries/science/chemistry/libmsym { };
