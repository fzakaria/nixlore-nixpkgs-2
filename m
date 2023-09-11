From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] eza: create exa compatiblity symlink
Date: Mon, 11 Sep 2023 18:51:17 +0000
Message-ID: <254600.patch.e27ce07e924b@nixpkgs.nixlore.dev>
In-Reply-To: <254600@nixpkgs.nixlore.dev>
References: <254600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254600/commits/e27ce07e924b95a3c814fa1bb818b038c7c32908
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/eza/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/misc/eza/default.nix b/pkgs/tools/misc/eza/default.nix
index de77265d832e..6d4951ca4c79 100644
--- a/pkgs/tools/misc/eza/default.nix
+++ b/pkgs/tools/misc/eza/default.nix
@@ -10,8 +10,12 @@
 , Security
 , libiconv
 , installShellFiles
+, exaAlias ? true
 }:
 
+# once eza upstream gets support for setting up a compatibilty symlink for exa, we should change
+# the handling here from postInstall to passing the required argument to the builder.
+
 rustPlatform.buildRustPackage rec {
   pname = "eza";
   version = "0.11.0";
@@ -43,6 +47,8 @@ rustPlatform.buildRustPackage rec {
       --bash completions/bash/eza \
       --fish completions/fish/eza.fish \
       --zsh completions/zsh/_eza
+  '' + lib.optionalString exaAlias ''
+    ln -s $out/bin/eza $out/bin/exa
   '';
 
   meta = with lib; {
