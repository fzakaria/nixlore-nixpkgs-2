From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tezos-rust-libs: fix build on darwin
Date: Fri, 05 May 2023 11:32:18 +0000
Message-ID: <230098.patch.0d130c22b6d9@nixpkgs.nixlore.dev>
In-Reply-To: <230098@nixpkgs.nixlore.dev>
References: <230098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230098/commits/0d130c22b6d9923112b7f2af33b791a8decfa204
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tezos-rust-libs/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tezos-rust-libs/default.nix b/pkgs/development/libraries/tezos-rust-libs/default.nix
index 72163acba83e..e59e5858eaac 100644
--- a/pkgs/development/libraries/tezos-rust-libs/default.nix
+++ b/pkgs/development/libraries/tezos-rust-libs/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitLab, stdenv, llvmPackages_12, cargo }:
+{ lib, fetchFromGitLab, stdenv, llvmPackages_12, cargo, libiconv }:
 
 stdenv.mkDerivation rec {
   version = "1.5";
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ llvmPackages_12.llvm cargo ];
   propagatedBuildDeps = [ llvmPackages_12.libllvm ];
+  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
 
   buildPhase = ''
     runHook preBuild
