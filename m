From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] Uhhhhhhhhhhhhhhhhhhhh add curl
Date: Tue, 12 Sep 2023 18:29:23 +0000
Message-ID: <254801.patch.eda6eddabd1c@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/eda6eddabd1c832489560f5ba3e368883fd17751
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix | 7 +++++++
 pkgs/stdenv/freebsd/default.nix                        | 4 ++--
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
index 3a0ed538a652..c8d7779bed32 100644
--- a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
+++ b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
@@ -25,6 +25,7 @@ in
     gzip
     bzip2
     xz
+    (lib.getBin curl)
     binutils-unwrapped
     llvmPackages_16.clang-unwrapped
     (runCommand "bsdcp" {} "mkdir -p $out/bin; cp ${freebsd.cp}/bin/cp $out/bin/bsdcp")
@@ -53,8 +54,14 @@ in
     (lib.getLib llvmPackages_16.libcxxabi)
     (lib.getLib llvmPackages_16.libunwind)
     (lib.getLib llvmPackages_16.compiler-rt)
+    (lib.getLib curl)
+    (lib.getLib nghttp2)
+    (lib.getLib brotli)
+    (lib.getLib libidn2)
+    (lib.getLib zstd)
 
     # headers
+    (lib.getDev curl)
     (lib.getDev zlib)
     (lib.getDev libxml2)
     (lib.getDev pcre2)
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 0ee960c7143b..1c5cd3f14449 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -27,8 +27,8 @@ let inherit (localSystem) system;
         hash = "sha256-01dHQyHH4xnnMTgKgYFN2ksgXhhnub6fBrgUFSYjRJ0=";
       };
       bootstrapFiles = {
-        url = "http://192.168.1.9:8000/gwvagb1rm9wkw9zs4f1mkgw9lq51i471-x86_64-freebsd14-bootstrap-files.tar.xz";
-        hash = "sha256-mhHfRDgAGJA8sb1hU6VCHC1cw1Q5Wim2R/aaG8bO5tg=";
+        url = "http://192.168.1.9:8000/xs6bzm0mbxpb8p7xw8k6s9bjfj1b5ixw-x86_64-freebsd14-bootstrap-files.tar.xz";
+        hash = "sha256-56FA0IOXVLDCo1Ng70Cu91e6K8H+gct4IIyO2onDpAY=";
       };
     };
   };
