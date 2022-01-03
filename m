From: "Erlend Hamberg" <erlend@hamberg.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Beam/Elixir: Add section on using an overlay
Date: Mon, 03 Jan 2022 15:43:08 +0000
Message-ID: <153348.patch.5edbd8ce8644@nixpkgs.nixlore.dev>
In-Reply-To: <153348@nixpkgs.nixlore.dev>
References: <153348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153348/commits/5edbd8ce86443ac0b0348853bd93e748f61a50b2
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/beam.section.md | 33 ++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
index 9b09d0329c5f..88c9c1b856c3 100644
--- a/doc/languages-frameworks/beam.section.md
+++ b/doc/languages-frameworks/beam.section.md
@@ -280,6 +280,39 @@ mkShell {
 }
 ```
 
+### Using an overlay
+
+If you need to use an overlay to change some attributes of a derivation, e.g. if you need a bugfix from a version that is not yet available in nixpkgs, you can override attributes such as `version` (and the corresponding `sha256`)…
+
+#### `nix/elixir-1.13.1.nix`
+
+```nix
+self: super:
+{
+  elixir_1_13 = super.elixir_1_13.override {
+    version = "1.13.1";
+    sha256 = "0z0b1w2vvw4vsnb99779c2jgn9bgslg7b1pmd9vlbv02nza9qj5p";
+  };
+}
+```
+
+… and then use this overlay in your development environment:
+
+#### `shell.nix`
+
+```nix
+let
+  elixir_1_13_1_overlay = import ./nix/elixir-1.13.1.nix;
+  pkgs = import <nixpkgs> { overlays = [ elixir_1_13_1_overlay ]; };
+in
+with pkgs;
+mkShell {
+  buildInputs = [
+    elixir_1_13
+  ];
+}
+```
+
 #### Elixir - Phoenix project {#elixir---phoenix-project}
 
 Here is an example `shell.nix`.
