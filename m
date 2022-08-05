From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_kaldi:_2021-12-03_=E2=86=92_2022-07-20?=
Date: Fri, 05 Aug 2022 13:10:27 +0000
Message-ID: <185255.patch.eea0304e4ede@nixpkgs.nixlore.dev>
In-Reply-To: <185255@nixpkgs.nixlore.dev>
References: <185255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185255/commits/eea0304e4edeabe212360ea4a54d8a2356ce4342
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kaldi-asr/kaldi/compare/2b016ab8cb018e031ab3bf01ec36cc2950c7e509..9af2c5c16389e141f527ebde7ee432a0c1df9fb9

- CMake builds in parallel by default.
- Auto-detection of blas link flags was removed by https://github.com/kaldi-asr/kaldi/commit/5a37217e107bc9cb5e4e1ad2b290cecbdedfa799
---
 pkgs/tools/audio/kaldi/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/audio/kaldi/default.nix b/pkgs/tools/audio/kaldi/default.nix
index 662a6f2b5348..0b0d4268fcf1 100644
--- a/pkgs/tools/audio/kaldi/default.nix
+++ b/pkgs/tools/audio/kaldi/default.nix
@@ -23,22 +23,22 @@ let
 in
 stdenv.mkDerivation {
   pname = "kaldi";
-  version = "2021-12-03";
+  version = "2022-07-20";
 
   src = fetchFromGitHub {
     owner = "kaldi-asr";
     repo = "kaldi";
-    rev = "2b016ab8cb018e031ab3bf01ec36cc2950c7e509";
-    sha256 = "sha256-R8CrY7cwU5XfeGEgeFuZ0ApsEcEmWN/lrZaCjz85tyk=";
+    rev = "9af2c5c16389e141f527ebde7ee432a0c1df9fb9";
+    sha256 = "sha256-+gX9cm5iUmeuufofxB6VZpjDjPp7+Lr/bhCSRypB0cU=";
   };
 
   cmakeFlags = [
     "-DKALDI_BUILD_TEST=off"
     "-DBUILD_SHARED_LIBS=on"
+    "-DLAPACK_LIBRARIES=-llapack"
+    "-DBLAS_LIBRARIES=-lblas"
   ];
 
-  enableParallelBuilding = true;
-
   preConfigure = ''
     mkdir bin
     cat > bin/git <<'EOF'
