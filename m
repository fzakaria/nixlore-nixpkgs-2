From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wip attempts, futile
Date: Tue, 02 May 2023 19:33:00 +0000
Message-ID: <229526.patch.83a8d480d715@nixpkgs.nixlore.dev>
In-Reply-To: <229526@nixpkgs.nixlore.dev>
References: <229526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229526/commits/83a8d480d715ec5194ad4a35778c1b32d9c0806e
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tplay/default.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/tplay/default.nix b/pkgs/tools/misc/tplay/default.nix
index f5c6592341e4..95588a7e5700 100644
--- a/pkgs/tools/misc/tplay/default.nix
+++ b/pkgs/tools/misc/tplay/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , fetchFromGitHub
 , rustPlatform
 , pkg-config
@@ -6,22 +7,26 @@
 , ffmpeg
 , llvmPackages_13
 , glibc
+, openssl
+, alsa-lib
+, rust-cbindgen
 }:
 
 let llvmPackages = llvmPackages_13; in
 rustPlatform.buildRustPackage rec {
   pname = "tplay";
-  version = "0.4.5";
+  version = "unstable-2023-10-23";
 
   src = fetchFromGitHub {
     # owner = "maxcurzi";
     owner = "maxcurzi";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-qt5I5rel88NWJZ6dYLCp063PfVmGTzkUUKgF3JkhLQk=";
+    # rev = "v${version}";
+    rev = "1f07e66e8331cc8abec04b7285d5759ccba8154b";
+    hash = "sha256-zGnnLDqP3vqS2KWBNZ1+7YrqKbRHe33c9dCWmFAb68c=";
   };
 
-  cargoHash = "sha256-7gG7V+QNp3YeRoLMSVO7bZL25jNr5EwT4FrvXoT2Gpo=";
+  cargoHash = "sha256-eVWOLA+5TVZulMs1q9+62EE7IGdWYugolp7QL6Qe03I=";
 
   configurePhase = ''
     export LIBCLANG_PATH="${llvmPackages.libclang.lib}/lib";
@@ -33,13 +38,19 @@ rustPlatform.buildRustPackage rec {
     llvmPackages.llvm
     pkg-config
     rustPlatform.bindgenHook
+    rust-cbindgen
   ];
 
   buildInputs = [
-    llvmPackages.libclang
+    alsa-lib
+    ffmpeg
     glibc
+    llvmPackages.clang
+    llvmPackages.libclang
     opencv
-    ffmpeg
+    openssl
+    stdenv.cc.cc.lib
+    stdenv.cc.cc
   ];
 
   meta = with lib; {
