From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] Do not include the stub libiconv in bootstrap files
Date: Tue, 12 Sep 2023 18:29:20 +0000
Message-ID: <254801.patch.65316ab3c67b@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/65316ab3c67b6cb68f4fdfa8cadc452b023f9a2e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix | 2 --
 pkgs/stdenv/freebsd/default.nix                        | 4 ++--
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
index 488c69f5b971..7ba687c9b7ae 100644
--- a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
+++ b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
@@ -35,7 +35,6 @@ in
     #freebsd.libcxx
     #freebsd.libcxxrt
     libcxxrt
-    libiconv
     zlib
     libxml2
     pcre2
@@ -52,7 +51,6 @@ in
     (lib.getLib llvmPackages_16.compiler-rt)
 
     # headers
-    (lib.getDev libiconv)
     (lib.getDev zlib)
     (lib.getDev libxml2)
     (lib.getDev pcre2)
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index 7179610582ff..918e9a19a225 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -27,8 +27,8 @@ let inherit (localSystem) system;
         hash = "sha256-01dHQyHH4xnnMTgKgYFN2ksgXhhnub6fBrgUFSYjRJ0=";
       };
       bootstrapFiles = {
-        url = "http://192.168.1.9:8000/sz9jvr7bxkl6xkg243hvpfi0vif68gnr-x86_64-freebsd14-bootstrap-files.tar.xz";
-        hash = "sha256-lCszO7iOKBE3RaNi/p155K8POka411gUOi8P1lbM1LA=";
+        url = "http://192.168.1.9:8000/g4vqf2876zwwhkbny3qm59vc00679bk3-x86_64-freebsd14-bootstrap-files.tar.xz";
+        hash = "sha256-S3ch3LEVNqmQoXFzoQbzAqvULhZ90YwWcE6S5AaAHBc=";
       };
     };
   };
