From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-show-asm: unbreak on darwin
Date: Thu, 20 Oct 2022 03:18:27 +0000
Message-ID: <196861.patch.0a66a6bbe222@nixpkgs.nixlore.dev>
In-Reply-To: <196861@nixpkgs.nixlore.dev>
References: <196861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196861/commits/0a66a6bbe2226e298909281dd7a4c775baada2de
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-show-asm/default.nix     | 31 +++++++++++++------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-show-asm/default.nix b/pkgs/development/tools/rust/cargo-show-asm/default.nix
index 094753f955ca..e67a6a696d69 100644
--- a/pkgs/development/tools/rust/cargo-show-asm/default.nix
+++ b/pkgs/development/tools/rust/cargo-show-asm/default.nix
@@ -1,13 +1,16 @@
 { lib
-, stdenv
-, fetchFromGitHub
 , rustPlatform
-, pkg-config
+, fetchFromGitHub
+, curl
 , installShellFiles
+, pkg-config
 , openssl
+, stdenv
+, darwin
 , nix-update-script
 , callPackage
 }:
+
 rustPlatform.buildRustPackage rec {
   pname = "cargo-asm";
   version = "0.1.24";
@@ -21,14 +24,25 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-S7OpHNjiTfQg7aPmHEx6Q/OV5QA9pB29F3MTIeiLAXg=";
 
-  nativeBuildInputs = [ pkg-config installShellFiles ];
-  buildInputs = [ openssl ];
+  nativeBuildInputs = [
+    curl.dev
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    curl
+    openssl
+  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    CoreFoundation
+    SystemConfiguration
+  ]);
 
   postInstall = ''
-    installShellCompletion --cmd foobar \
+    installShellCompletion --cmd cargo-asm \
       --bash <($out/bin/cargo-asm --bpaf-complete-style-bash) \
       --fish <($out/bin/cargo-asm --bpaf-complete-style-fish) \
-      --zsh  <($out/bin/cargo-asm --bpaf-complete-style-zsh )
+      --zsh  <($out/bin/cargo-asm --bpaf-complete-style-zsh)
   '';
 
   passthru = {
@@ -44,7 +58,6 @@ rustPlatform.buildRustPackage rec {
     description = "Cargo subcommand showing the assembly, LLVM-IR and MIR generated for Rust code";
     homepage = "https://github.com/pacak/cargo-show-asm";
     license = with licenses; [ asl20 mit ];
-    maintainers = with maintainers; [ oxalica ];
-    broken = stdenv.isDarwin; # FIXME: Seems to have issue compiling bundled curl.
+    maintainers = with maintainers; [ figsoda oxalica ];
   };
 }
