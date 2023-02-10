From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.melpaStablepackages.epkg: Add sqlite as dependency
Date: Fri, 10 Feb 2023 07:56:25 +0000
Message-ID: <215647.patch.be8dcd6bbf07@nixpkgs.nixlore.dev>
In-Reply-To: <215647@nixpkgs.nixlore.dev>
References: <215647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215647/commits/be8dcd6bbf07d90568d36caa57b77be50418f3ee
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix        | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index d3c3d5890858..6ce924adf11c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -194,6 +194,13 @@ let
           stripDebugList = [ "share" ];
         });
 
+        epkg = super.epkg.overrideAttrs (old: {
+          postPatch = ''
+            substituteInPlace lisp/epkg.el \
+              --replace '(call-process "sqlite3"' '(call-process "${pkgs.sqlite}/bin/sqlite3"'
+          '';
+        });
+
         erlang = super.erlang.overrideAttrs (attrs: {
           buildInputs = attrs.buildInputs ++ [
             pkgs.perl
