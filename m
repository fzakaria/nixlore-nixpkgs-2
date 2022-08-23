From: =?utf-8?q?Anders_Christiansen_S=C3=B8rby?= <anders@sorby.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP SurrealDB package and service #187973
Date: Tue, 23 Aug 2022 08:39:40 +0000
Message-ID: <187990.patch.9b4e8a51009f@nixpkgs.nixlore.dev>
In-Reply-To: <187990@nixpkgs.nixlore.dev>
References: <187990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187990/commits/9b4e8a51009f8da7582974262826dd9da1a2e4d3
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP
---
 pkgs/servers/nosql/surrealdb/default.nix | 76 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/servers/nosql/surrealdb/default.nix

diff --git a/pkgs/servers/nosql/surrealdb/default.nix b/pkgs/servers/nosql/surrealdb/default.nix
new file mode 100644
index 000000000000..2fb76399694f
--- /dev/null
+++ b/pkgs/servers/nosql/surrealdb/default.nix
@@ -0,0 +1,76 @@
+{ stdenv, lib, llvm, fetchFromGitHub, openssl, zlib, rustPlatform, binutils, cmake, protobuf, perl, llvmPackages, qemu }:
+
+let
+  common = { version, sha256 }: rustPlatform.buildRustPackage {
+    pname = "surrealdb";
+    inherit version;
+
+    src = fetchFromGitHub {
+      repo = "surrealdb";
+      owner = "surrealdb";
+      rev = "${version}";
+      inherit sha256;
+    };
+    PROTOC = "${protobuf}/bin/protoc";
+    PROTOBUF_ROOT_DIR = "${protobuf}";
+    LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
+
+    nativeBuildInputs = [ cmake llvm perl qemu binutils ];
+    buildInputs = [ openssl zlib protobuf ];
+    cargoSha256 = "sha256-KnBmGyUCrLwUbNolxZj4DIrMlEspEBPjcpaIwd1xFFE=";
+
+    meta = with lib; {
+      homepage = "https://surrealdb.com";
+      description = "A native multi-model database with flexible data models for documents, graphs, and key-values";
+      license = [ licenses.mit licenses.asl20 ];
+      platforms = platforms.linux;
+      maintainers = [ ];
+    };
+  };
+  prebuilt = { version, sha256 }:
+    let
+      SURREALDB_ROOT = "https://download.surrealdb.com";
+
+      ext = "tgz";
+
+      oss = "linux"; # TODO fix
+      cpu = "amd64";
+      arc = "${oss}-${cpu}";
+      url = "${SURREALDB_ROOT}/${version}/surreal-v${version}.${arc}.${ext}";
+      tar =
+        builtins.fetchTarball {
+          inherit url sha256;
+
+        };
+    in
+    stdenv.mkDerivation {
+      pname = "surrealdb";
+      inherit version;
+      src = tar;
+      dontUnpack = true;
+
+      installPhase = ''
+        mkdir -p $out/bin
+        ln -sf ${tar} $out/bin/surrealdb
+      '';
+
+      meta = with lib; {
+        homepage = "https://surrealdb.com";
+        description = "";
+        license = [ licenses.bsl11 licenses.asl20 ];
+        platforms = platforms.linux;
+        maintainers = [ ];
+      };
+    };
+in
+(common {
+  version = "v1.0.0-beta.6";
+  sha256 = "sha256-C2+Oo2IbI5g27kfQZcBm44Uhin/KMFfq/dPINqopy+k=";
+
+}) //
+{
+  prebuilt = prebuilt {
+    version = "v1.0.0-beta.6";
+    sha256 = "sha256:08610fi0i420rrqwrzfnvirrf97wfdlcbb0dpzfb34mnwn4pbkd7";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9c5cbccf78a..90f7c96100fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11216,6 +11216,8 @@ with pkgs;
 
   svtplay-dl = callPackage ../tools/misc/svtplay-dl { };
 
+  surrealdb = callPackage ../servers/nosql/surrealdb { };
+
   sycl-info = callPackage ../development/libraries/sycl-info { };
 
   symengine = callPackage ../development/libraries/symengine { };
