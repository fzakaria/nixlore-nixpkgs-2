From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mcfm: fix gcc-flavored lhapdf for darwin
Date: Mon, 16 May 2022 22:45:47 +0000
Message-ID: <173321.patch.588d62e2d410@nixpkgs.nixlore.dev>
In-Reply-To: <173321@nixpkgs.nixlore.dev>
References: <173321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173321/commits/588d62e2d410716769d08358e7fe20b537bd626b
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An updated LHAPDF picks up CoreFoundation from `python-config --libs`,
which isn't present in gccStdenv.
---
 pkgs/development/libraries/physics/lhapdf/default.nix | 6 ++++--
 pkgs/top-level/all-packages.nix                       | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/physics/lhapdf/default.nix b/pkgs/development/libraries/physics/lhapdf/default.nix
index c31d9794407f..991309b54d46 100644
--- a/pkgs/development/libraries/physics/lhapdf/default.nix
+++ b/pkgs/development/libraries/physics/lhapdf/default.nix
@@ -16,10 +16,12 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ makeWrapper ]
-    ++ lib.optionals (lib.versionAtLeast python.version "3.10") [ python.pkgs.cython ];
+    ++ lib.optionals (python != null && lib.versionAtLeast python.version "3.10") [ python.pkgs.cython ];
   buildInputs = [ python ];
 
-  preBuild = lib.optionalString (lib.versionAtLeast python.version "3.10") ''
+  configureFlags = lib.optionals (python == null) [ "--disable-python" ];
+
+  preBuild = lib.optionalString (python != null && lib.versionAtLeast python.version "3.10") ''
     rm wrappers/python/lhapdf.cpp
   '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 03b807a06863..9b3cef9a6b83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33164,7 +33164,7 @@ with pkgs;
 
   mcfm = callPackage ../applications/science/physics/MCFM {
     stdenv = gccStdenv;
-    lhapdf = lhapdf.override { stdenv = gccStdenv; };
+    lhapdf = lhapdf.override { stdenv = gccStdenv; python = null; };
   };
 
   nnpdf = callPackage ../applications/science/physics/nnpdf { };
