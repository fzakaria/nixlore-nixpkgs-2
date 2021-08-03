From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] emacs.pkgs.font-lock-plus: Fix build
Date: Tue, 03 Aug 2021 17:25:26 +0000
Message-ID: <132566.patch.03bb707cb20b@nixpkgs.nixlore.dev>
In-Reply-To: <132566@nixpkgs.nixlore.dev>
References: <132566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132566/commits/03bb707cb20b4a40291c42538b9d005c2776d307
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/font-lock-plus/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/font-lock-plus/default.nix b/pkgs/applications/editors/emacs/elisp-packages/font-lock-plus/default.nix
index fdb28f447192..3cea9ae4ef09 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/font-lock-plus/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/font-lock-plus/default.nix
@@ -1,6 +1,6 @@
-{ fetchurl, lib, melpaBuild, writeText }:
+{ fetchurl, lib, trivialBuild, writeText }:
 
-melpaBuild {
+trivialBuild {
   pname = "font-lock+";
   version = "20180101.25";
 
@@ -10,8 +10,6 @@ melpaBuild {
     name = "font-lock+.el";
   };
 
-  recipe = writeText "recipe" "(font-lock+ :fetcher github :repo \"\")";
-
   meta = {
     homepage = "https://melpa.org/#/font-lock+";
     license = lib.licenses.gpl2Plus;
