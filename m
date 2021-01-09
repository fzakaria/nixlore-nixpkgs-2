From: "adkabo" <61999878+adkabo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmdstan: bump to 2.25.0
Date: Sat, 09 Jan 2021 10:36:14 +0000
Message-ID: <108843.patch.f2749e0ad594@nixpkgs.nixlore.dev>
In-Reply-To: <108843@nixpkgs.nixlore.dev>
References: <108843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108843/commits/f2749e0ad594bd2f9b1b073b58611a7070a56092
X-GitHub-Login: adkabo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/cmdstan/default.nix | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/cmdstan/default.nix b/pkgs/development/compilers/cmdstan/default.nix
index 87d3f0ef00ce..b7896ae92380 100644
--- a/pkgs/development/compilers/cmdstan/default.nix
+++ b/pkgs/development/compilers/cmdstan/default.nix
@@ -1,16 +1,30 @@
-{ stdenv, fetchurl, python, runtimeShell }:
+{ stdenv, fetchurl, python, runtimeShell, bash }:
 
-stdenv.mkDerivation {
-  name = "cmdstan-2.17.1";
+let
+  name = "cmdstan";
+  version = "2.25.0";
+in stdenv.mkDerivation {
+  name = "${name}-${version}";
 
   src = fetchurl {
-    url = "https://github.com/stan-dev/cmdstan/releases/download/v2.17.1/cmdstan-2.17.1.tar.gz";
-    sha256 = "1vq1cnrkvrvbfl40j6ajc60jdrjcxag1fi6kff5pqmadfdz9564j";
+    url =
+      "https://github.com/stan-dev/cmdstan/releases/download/v2.25.0/${name}-${version}.tar.gz";
+    sha256 = "sha256:0jjsp65cc5jm16c74378lcm17c4d7xn163vm0whg51nk2djhrnbb";
   };
 
   buildFlags = [ "build" ];
   enableParallelBuilding = true;
 
+  # Hack to avoid TMPDIR in RPATHs.
+  # Copied from https://github.com/NixOS/nixpkgs/commit/f5c568446a12dbf58836925c5487e5cdad1fa578
+  preFixup = ''rm -rf "$(pwd)" && mkdir "$(pwd)" '';
+
+  patchPhase = ''
+    substituteInPlace stan/lib/stan_math/make/libraries --replace "/usr/bin/env bash" ${bash}/bin/bash
+
+    patchShebangs .
+      '';
+
   doCheck = true;
   checkInputs = [ python ];
   checkPhase = "python ./runCmdStanTests.py src/test/interface"; # see #5368
