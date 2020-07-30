From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oneDNN: disable tests to avoid illegal instructions
Date: Thu, 30 Jul 2020 08:31:48 +0000
Message-ID: <94220.patch.2598f0e60718@nixpkgs.nixlore.dev>
In-Reply-To: <94220@nixpkgs.nixlore.dev>
References: <94220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94220/commits/2598f0e60718eb7b2b1716dded6a12c442b23f57
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oneDNN tests fail on some Hydra builders because they do not support SSE
4.2. Unfortunately, oneDNN does not seem to work without SSE 4.2, see
issues #93692 and #93747.
---
 pkgs/development/libraries/oneDNN/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/oneDNN/default.nix b/pkgs/development/libraries/oneDNN/default.nix
index 80daf83de83d..865a0ab77244 100644
--- a/pkgs/development/libraries/oneDNN/default.nix
+++ b/pkgs/development/libraries/oneDNN/default.nix
@@ -18,21 +18,13 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  doCheck = true;
-
-  cmakeFlags = [
-    # oneDNN compiles with -msse4.1 by default, but not all x86_64
-    # CPUs support SSE 4.1.
-    "-DDNNL_ARCH_OPT_FLAGS="
-  ];
+  # Tests fail on some Hydra builders, because they do not support SSE4.2.
+  doCheck = false;
 
   # The test driver doesn't add an RPath to the build libdir
   preCheck = ''
     export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}$PWD/src
     export DYLD_LIBRARY_PATH=$DYLD_LIBRARY_PATH''${DYLD_LIBRARY_PATH:+:}$PWD/src
-  '' + lib.optionalString stdenv.isx86_64 ''
-    # Use baseline SIMD in case CPU features get misdetected.
-    export DNNL_MAX_CPU_ISA=SSE41
   '';
 
   # The cmake install gets tripped up and installs a nix tree into $out, in
