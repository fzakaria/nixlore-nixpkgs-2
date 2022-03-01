From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml: rename name to pname
Date: Tue, 01 Mar 2022 13:56:15 +0000
Message-ID: <162368.patch.103f0186e15a@nixpkgs.nixlore.dev>
In-Reply-To: <162368@nixpkgs.nixlore.dev>
References: <162368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162368/commits/103f0186e15a0485a9cd612b710e17e91e561e31
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/generic.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index 51c45616d395..0573b43f5e23 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -28,7 +28,7 @@ in
 let
    useNativeCompilers = !stdenv.isMips;
    inherit (lib) optional optionals optionalString;
-   name = "ocaml${optionalString aflSupport "+afl"}${optionalString spaceTimeSupport "+spacetime"}${optionalString flambdaSupport "+flambda"}-${version}";
+   pname = "ocaml${optionalString aflSupport "+afl"}${optionalString spaceTimeSupport "+spacetime"}${optionalString flambdaSupport "+flambda"}";
 in
 
 let
@@ -41,10 +41,7 @@ in
 
 stdenv.mkDerivation (args // {
 
-  inherit name;
-  inherit version;
-
-  inherit src;
+  inherit pname version src;
 
   patches = map fetchpatch' patches;
 
