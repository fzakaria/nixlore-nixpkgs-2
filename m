From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/57] emacs.pkgs.font-lock-plus: Fix build
Date: Fri, 13 Aug 2021 01:57:04 +0000
Message-ID: <133695.patch.9d1a753c1ef1@nixpkgs.nixlore.dev>
In-Reply-To: <133695@nixpkgs.nixlore.dev>
References: <133695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133695/commits/9d1a753c1ef1d415e29ec0e567af2af2deaedd2f
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 03bb707cb20b4a40291c42538b9d005c2776d307)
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
