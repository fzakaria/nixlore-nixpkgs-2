From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.{ghc962,ghcHEAD}: minify files in doc output
Date: Sat, 08 Jul 2023 14:41:01 +0000
Message-ID: <242291.patch.1cff2e5e2265@nixpkgs.nixlore.dev>
In-Reply-To: <242291@nixpkgs.nixlore.dev>
References: <242291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242291/commits/1cff2e5e22656d7f1fb02ce207d81e258b45bf4d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/common-hadrian.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 60d54e791a60..6a74531f8ac7 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -166,6 +166,10 @@
     && !stdenv.hostPlatform.isMusl
   )
 
+, minify
+, moreutils
+, doMinifyDocs ? enableDocs && lib.meta.availableOn minify stdenv.buildPlatform
+
 , # Whether to disable the large address space allocator
   # necessary fix for iOS: https://www.reddit.com/r/haskell/comments/4ttdz1/building_an_osxi386_to_iosarm64_cross_compiler/d5qvd67/
   disableLargeAddressSpace ? stdenv.targetPlatform.isiOS
@@ -402,6 +406,9 @@ stdenv.mkDerivation ({
     autoSignDarwinBinariesHook
   ] ++ lib.optionals enableDocs [
     sphinx
+  ] ++ lib.optionals doMinifyDocs [
+    minify
+    moreutils # sponge
   ];
 
   # For building runtime libs
@@ -469,6 +476,10 @@ stdenv.mkDerivation ({
 
     # Install the bash completion file.
     install -Dm 644 utils/completion/ghc.bash $out/share/bash-completion/completions/${targetPrefix}ghc
+  '' + lib.optionalString doMinifyDocs ''
+    find "$doc" \
+      -type f -and '(' -name '*.html' -or -name '*.css' -or -name '*.js' ')' \
+      -exec sh -c 'minify $1 | sponge $1' -- '{}' \;
   '';
 
   passthru = {
