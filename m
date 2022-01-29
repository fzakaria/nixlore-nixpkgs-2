From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libf2c: explicitly disable parallel builds
Date: Sat, 29 Jan 2022 12:38:17 +0000
Message-ID: <157279.patch.32d45883a8c3@nixpkgs.nixlore.dev>
In-Reply-To: <157279@nixpkgs.nixlore.dev>
References: <157279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157279/commits/32d45883a8c34cf9d4e98c14ac601a2c4ecf8313
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempt to enable build parallelism exposes missing dependency:

  libf2c> main.c:4:10: fatal error: signal1.h: No such file or directory
  libf2c>     4 | #include "signal1.h"
  libf2c>       |          ^~~~~~~~~~~
---
 pkgs/development/libraries/libf2c/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libf2c/default.nix b/pkgs/development/libraries/libf2c/default.nix
index 5a5d8b93057a..a2cb4d2bd246 100644
--- a/pkgs/development/libraries/libf2c/default.nix
+++ b/pkgs/development/libraries/libf2c/default.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
+  # Makefile is missing depepdencies on generated headers:
+  #   main.c:4:10: fatal error: signal1.h: No such file or directory
+  enableParallelBuilding = false;
+
   meta = {
     description = "F2c converts Fortran 77 source code to C";
     homepage = "http://www.netlib.org/f2c/";
