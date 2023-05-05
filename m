From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidcheck: unstable-2020-12-19 -> unstable-2023-04-16
Date: Fri, 05 May 2023 09:42:02 +0000
Message-ID: <230077.patch.74aed074ecda@nixpkgs.nixlore.dev>
In-Reply-To: <230077@nixpkgs.nixlore.dev>
References: <230077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230077/commits/74aed074ecda8461c0f4ee276216e80d3df556f5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed gcc build failure among other things:

    https://github.com/emil-e/rapidcheck/pull/304/commits/184312e0699ab7d2fe569bf3709d48781398153c

While at it added trivial updater.
---
 pkgs/development/libraries/rapidcheck/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/rapidcheck/default.nix b/pkgs/development/libraries/rapidcheck/default.nix
index a8a87dfd1172..4d8f34f58c8c 100644
--- a/pkgs/development/libraries/rapidcheck/default.nix
+++ b/pkgs/development/libraries/rapidcheck/default.nix
@@ -1,14 +1,19 @@
-{ lib, stdenv, cmake, fetchFromGitHub }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, unstableGitUpdater
+}:
 
 stdenv.mkDerivation rec {
   pname = "rapidcheck";
-  version = "unstable-2020-12-19";
+  version = "unstable-2023-04-16";
 
   src = fetchFromGitHub {
     owner = "emil-e";
     repo  = "rapidcheck";
-    rev   = "b78f89288c7e086d06e2a1e10b605d8375517a8a";
-    sha256 = "0fj11gbhkaxbsgix2im7vdfvr26l75b8djk462sfw8xrwrfkjbdz";
+    rev   = "a5724ea5b0b00147109b0605c377f1e54c353ba2";
+    hash = "sha256-nq2VBDREkAOnvtdYr3m0TYNXx7mv9hbV5HZFVL2uTTg=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -21,6 +26,8 @@ stdenv.mkDerivation rec {
     rm $out/extras/**/CMakeLists.txt
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = with lib; {
     description = "A C++ framework for property based testing inspired by QuickCheck";
     inherit (src.meta) homepage;
