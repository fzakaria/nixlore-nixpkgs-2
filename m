From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.sql: Exclude builtin package
Date: Sun, 10 Sep 2023 13:59:36 +0000
Message-ID: <254414.patch.08a72f2b024f@nixpkgs.nixlore.dev>
In-Reply-To: <254414@nixpkgs.nixlore.dev>
References: <254414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254414/commits/08a72f2b024f377de127022c49655ce5a2478f1d
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/manual-packages.nix           | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 0f28ed8f8f02..ffda6da66812 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -91,6 +91,9 @@ in
 
   youtube-dl = callPackage ./manual-packages/youtube-dl { };
 
+  # Exclude builtins
+  sql = null;
+
   # From old emacsPackages (pre emacsPackagesNg)
   cedille = callPackage ./manual-packages/cedille { inherit (pkgs) cedille; };
   color-theme-solarized = callPackage ./manual-packages/color-theme-solarized { };
