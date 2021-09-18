From: "Michael Stone" <m@mstone.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] darwin.stdenv: make sigtool updates recommended by @thefloweringash
Date: Sat, 18 Sep 2021 18:38:35 +0000
Message-ID: <138453.patch.0c07b002c395@nixpkgs.nixlore.dev>
In-Reply-To: <138453@nixpkgs.nixlore.dev>
References: <138453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138453/commits/0c07b002c395f79508c17f79d61792a36386ec75
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While reviewing NixOS/nixpkgs#138453, @thefloweringash recommended two darwin
stdenv edits in the following [gist]:

  1. a comment on how to simplify boostrapTools.installPhase in the future and

  2. an adjustment for a change made by an earlier commit to change `codesign`
     from being a shell-script wrapper to native binary.

[gist]: https://gist.github.com/thefloweringash/032517aec4e929c41a85efb24b33e16c
---
 pkgs/stdenv/darwin/default.nix              | 6 ++++++
 pkgs/stdenv/darwin/make-bootstrap-tools.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index b5a9f0cc5cb9..81313fb390ec 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -268,6 +268,12 @@ rec {
               ${bootstrapTools}/bin/codesign > $out/bin/codesign
             chmod a+x $out/bin/codesign
           '';
+          # on next bootstrap tools update, use the following:
+          # installPhase = ''
+          #   mkdir -p $out/bin
+          #   ln -s ${bootstrapTools}/bin/sigtool  $out/bin
+          #   ln -s ${bootstrapTools}/bin/codesign $out/bin
+          # '';
         };
 
         print-reexports = stdenv.mkDerivation {
diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
index c62e72f6047c..434eadb38bf0 100644
--- a/pkgs/stdenv/darwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
@@ -206,7 +206,7 @@ in rec {
       done
 
       for i in $out/bin/*; do
-        if test -x "$i" -a ! -L "$i" -a "$(basename $i)" != codesign; then
+        if test -x "$i" -a ! -L "$i"; then
           echo "Adding @executable_path to rpath in $i"
           ${stdenv.cc.targetPrefix}install_name_tool -add_rpath '@executable_path/../lib' $i
         fi
