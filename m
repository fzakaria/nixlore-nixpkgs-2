From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Stash incomplete work on minimizing texdoc installation
Date: Fri, 21 Apr 2023 08:12:15 +0000
Message-ID: <227408.patch.e60cbf54246d@nixpkgs.nixlore.dev>
In-Reply-To: <227408@nixpkgs.nixlore.dev>
References: <227408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227408/commits/e60cbf54246d86ee7e5d6086f27318de6e3ce0c4
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix     | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f31162129a06..23e6e1255ff6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -746,7 +746,21 @@ self: super: {
   Southpaw = dontDistribute super.Southpaw;
 
   # Add pdflatex to let it build docs (ends up in lhs2tex.doc)
-  lhs2tex = addBuildTools [ pkgs.texlive.combined.scheme-full ] super.lhs2tex;
+  lhs2tex = addBuildTools [
+    (pkgs.texlive.combine { inherit (pkgs.texlive)
+      scheme-basic
+      koma-script
+      stmaryrd
+      paralist
+      relsize
+      psnfss
+      palatino
+      mathpazo
+      rsfs
+      ec
+      ;
+    })
+  ] super.lhs2tex;
 
   # https://ghc.haskell.org/trac/ghc/ticket/9825
   vimus = overrideCabal (drv: { broken = pkgs.stdenv.isLinux && pkgs.stdenv.isi686; }) super.vimus;
