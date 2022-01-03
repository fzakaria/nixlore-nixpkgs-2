From: "Erlend Hamberg" <erlend@hamberg.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Combine the elixir overlay code snippets
Date: Mon, 03 Jan 2022 15:43:09 +0000
Message-ID: <153348.patch.dd8a86901f29@nixpkgs.nixlore.dev>
In-Reply-To: <153348@nixpkgs.nixlore.dev>
References: <153348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153348/commits/dd8a86901f29de02480cd367ee0106f960971a11
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/beam.section.md | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
index 88c9c1b856c3..6552f6cce5e5 100644
--- a/doc/languages-frameworks/beam.section.md
+++ b/doc/languages-frameworks/beam.section.md
@@ -282,27 +282,18 @@ mkShell {
 
 ### Using an overlay
 
-If you need to use an overlay to change some attributes of a derivation, e.g. if you need a bugfix from a version that is not yet available in nixpkgs, you can override attributes such as `version` (and the corresponding `sha256`)…
-
-#### `nix/elixir-1.13.1.nix`
-
-```nix
-self: super:
-{
-  elixir_1_13 = super.elixir_1_13.override {
-    version = "1.13.1";
-    sha256 = "0z0b1w2vvw4vsnb99779c2jgn9bgslg7b1pmd9vlbv02nza9qj5p";
-  };
-}
-```
-
-… and then use this overlay in your development environment:
+If you need to use an overlay to change some attributes of a derivation, e.g. if you need a bugfix from a version that is not yet available in nixpkgs, you can override attributes such as `version` (and the corresponding `sha256`) and then use this overlay in your development environment:
 
 #### `shell.nix`
 
 ```nix
 let
-  elixir_1_13_1_overlay = import ./nix/elixir-1.13.1.nix;
+  elixir_1_13_1_overlay = (self: super: {
+      elixir_1_13 = super.elixir_1_13.override {
+        version = "1.13.1";
+        sha256 = "0z0b1w2vvw4vsnb99779c2jgn9bgslg7b1pmd9vlbv02nza9qj5p";
+      };
+    });
   pkgs = import <nixpkgs> { overlays = [ elixir_1_13_1_overlay ]; };
 in
 with pkgs;
