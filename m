From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmp
Date: Fri, 03 Feb 2023 23:34:29 +0000
Message-ID: <214432.patch.dbeb7afabc6c@nixpkgs.nixlore.dev>
In-Reply-To: <214432@nixpkgs.nixlore.dev>
References: <214432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214432/commits/dbeb7afabc6cfed20cf04289095593cd85113f08
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/gprbuild/default.nix            | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gprbuild/default.nix b/pkgs/development/tools/build-managers/gprbuild/default.nix
index b66944506542..05861c977779 100644
--- a/pkgs/development/tools/build-managers/gprbuild/default.nix
+++ b/pkgs/development/tools/build-managers/gprbuild/default.nix
@@ -6,10 +6,11 @@
 , which
 , gnat
 , xmlada
+, fixDarwinDylibNames
 , enableShared ? !stdenv.hostPlatform.isStatic
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation ({
   pname = "gprbuild";
 
   # See ./boot.nix for an explanation of the gprbuild setupHook,
@@ -26,7 +27,7 @@ stdenv.mkDerivation {
     gnat
     gprbuild-boot
     which
-  ];
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
 
   propagatedBuildInputs = [
     xmlada
@@ -63,4 +64,6 @@ stdenv.mkDerivation {
   postInstall = ''
     rm $out/doinstall
   '';
-}
+} // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+  NIX_LDFLAGS = "-rpath $out/lib";
+})
