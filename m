From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] just: build offline documentation
Date: Wed, 03 May 2023 04:17:58 +0000
Message-ID: <229591.patch.816aa8db8158@nixpkgs.nixlore.dev>
In-Reply-To: <229591@nixpkgs.nixlore.dev>
References: <229591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229591/commits/816aa8db8158b246b94d9476794d9d8b91a400bd
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/just/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/just/default.nix b/pkgs/development/tools/just/default.nix
index fd97cc2634fd..ec21765e3a3e 100644
--- a/pkgs/development/tools/just/default.nix
+++ b/pkgs/development/tools/just/default.nix
@@ -6,11 +6,13 @@
 , bash
 , installShellFiles
 , libiconv
+, mdbook
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "just";
   version = "1.13.0";
+  outputs = [ "out" "man" "doc" ];
 
   src = fetchFromGitHub {
     owner = "casey";
@@ -21,7 +23,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-91C/5m2avsW7GKQDg/Ez9fzzFhe8ih1De1RbV/MBJbM=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [ installShellFiles mdbook ];
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
 
   preCheck = ''
@@ -42,6 +44,15 @@ rustPlatform.buildRustPackage rec {
     cp $TMPDIR/string.rs tests/string.rs
   '';
 
+  postBuild = ''
+    cargo run --package generate-book
+
+    # No linkcheck in sandbox
+    echo 'optional = true' >> book/en/book.toml
+    mdbook build book/en
+    find .
+  '';
+
   checkFlags = [
     "--skip=edit" # trying to run "vim" fails as there's no /usr/bin/env or which in the sandbox to find vim and the dependency is not easily patched
     "--skip=run_shebang" # test case very rarely fails with "Text file busy"
@@ -49,6 +60,8 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
+    mkdir -p $doc/share/doc/$name
+    mv ./book/en/build/html $doc/share/doc/$name
     installManPage man/just.1
 
     installShellCompletion --cmd just \
