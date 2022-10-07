From: =?utf-8?q?Elizabeth_Pa=C5=BA?= <me@ehllie.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ante: unstable-08-22 -> unstable-10-06
Date: Fri, 07 Oct 2022 08:26:34 +0000
Message-ID: <194890.patch.1aa7f3dfdf29@nixpkgs.nixlore.dev>
In-Reply-To: <194890@nixpkgs.nixlore.dev>
References: <194890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194890/commits/1aa7f3dfdf297779889ce807234c5c5abe8e0fc4
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ante/default.nix | 27 ++++++++++++++-------
 pkgs/top-level/all-packages.nix             |  2 +-
 2 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/ante/default.nix b/pkgs/development/compilers/ante/default.nix
index 7730c594204d..2727e1549f5d 100644
--- a/pkgs/development/compilers/ante/default.nix
+++ b/pkgs/development/compilers/ante/default.nix
@@ -1,49 +1,58 @@
 { fetchFromGitHub
+, installShellFiles
 , lib
 , libffi
 , libxml2
-, llvmPackages_13
+, llvmPackages # By default this is llvmPackages_13 from the callPackage call
 , ncurses
 , rustPlatform
 }:
 
 rustPlatform.buildRustPackage {
   pname = "ante";
-  version = "unstable-2022-08-22";
+  version = "unstable-2022-10-06";
   src = fetchFromGitHub {
     owner = "jfecher";
     repo = "ante";
-    rev = "8b708d549c213c34e4ca62d31cf0dd25bfa7b548";
-    sha256 = "sha256-s8nDuG32lI4pBLsOzgfyUGpc7/r0j4EhzH54ErBK7A0=";
+    rev = "867cfea7334a241908207dc665f6614e07b77b77";
+    sha256 = "plXwewVYF/E7SO1qHFA/MhvCP0iWB1V/i1RbmuzNFlk=";
   };
-  cargoSha256 = "sha256-29D7kPG7vop9lIxWQnaHkCTRY8YsCjERRCOvbU7oemQ=";
+  cargoSha256 = "NwK8BbXFneemfFFa9oxGzmxZ3QCzon3TKNCilhK3yR8=";
 
   /*
      https://crates.io/crates/llvm-sys#llvm-compatibility
      llvm-sys requires a specific version of llvmPackages,
      that is not the same as the one included by default with rustPlatform.
   */
-  nativeBuildInputs = [ llvmPackages_13.llvm ];
+  nativeBuildInputs = [ llvmPackages.llvm installShellFiles ];
   buildInputs = [ libffi libxml2 ncurses ];
 
   postPatch = ''
     substituteInPlace tests/golden_tests.rs --replace \
       'target/debug' "target/$(rustc -vV | sed -n 's|host: ||p')/release"
   '';
+
   preBuild =
     let
-      major = lib.versions.major llvmPackages_13.llvm.version;
-      minor = lib.versions.minor llvmPackages_13.llvm.version;
+      major = lib.versions.major llvmPackages.llvm.version;
+      minor = lib.versions.minor llvmPackages.llvm.version;
       llvm-sys-ver = "${major}${builtins.substring 0 1 minor}";
     in
     ''
       # On some architectures llvm-sys is not using the package listed inside nativeBuildInputs
-      export LLVM_SYS_${llvm-sys-ver}_PREFIX=${llvmPackages_13.llvm.dev}
+      export LLVM_SYS_${llvm-sys-ver}_PREFIX=${llvmPackages.llvm.dev}
       export ANTE_STDLIB_DIR=$out/lib
       mkdir -p $ANTE_STDLIB_DIR
       cp -r $src/stdlib/* $ANTE_STDLIB_DIR
     '';
 
+  postInstall = ''
+    installShellCompletion --cmd ante \
+      --bash <($out/bin/ante --shell-completion bash) \
+      --fish <($out/bin/ante --shell-completion fish) \
+      --zsh <($out/bin/ante --shell-completion zsh)
+  '';
+
   meta = with lib; {
     homepage = "https://antelang.org/";
     description = "A low-level functional language for exploring refinement types, lifetime inference, and algebraic effects";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 422aee796215..2047db6bfd9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13176,7 +13176,7 @@ with pkgs;
 
   algol68g = callPackage ../development/compilers/algol68g { };
 
-  ante = callPackage ../development/compilers/ante { };
+  ante = callPackage ../development/compilers/ante { llvmPackages = llvmPackages_13; };
 
   armips = callPackage ../development/compilers/armips {
     stdenv = gcc10Stdenv;
