From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] emacsPackages.ebuild-mode: 1.65 -> 1.67
Date: Sat, 16 Sep 2023 18:14:08 +0000
Message-ID: <255516.patch.65fe85185e91@nixpkgs.nixlore.dev>
In-Reply-To: <255516@nixpkgs.nixlore.dev>
References: <255516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255516/commits/65fe85185e91625817a1dca31ba513592512e310
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/ebuild-mode/default.nix      | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix
index 510f4bac15c8..1286c9fc6466 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix
@@ -2,14 +2,15 @@
 
 melpaBuild rec {
   pname = "ebuild-mode";
-  version = "1.65";
+  version = "1.67";
 
   src = fetchurl {
-    url = "https://dev.gentoo.org/~ulm/emacs/${pname}-${version}.tar.xz";
-    sha256 = "sha256-vJ+UlPMIuZ02da9R67wIq2dVaWElu/sYmWx2KgBQ9B8=";
+    url = "https://dev.gentoo.org/~ulm/emacs/ebuild-mode-${version}.tar.xz";
+    hash = "sha256-5qxHpu1BLtI8LFnL/sAoqmo80zeyElxIdFtAsfMefUE=";
   };
 
-  commit = "not-used-but-has-to-be-set";
+  # not used but needs to be set; why?
+  commit = "e7b45096283ac8836f208babddfd1ea1c1d1d1d";
 
   recipe = writeText "recipe" ''
     (ebuild-mode
@@ -17,9 +18,10 @@ melpaBuild rec {
       :fetcher git)
   '';
 
-  meta = with lib; {
+  meta = {
+    homepage = "https://gitweb.gentoo.org/proj/ebuild-mode.git/";
     description = "Major modes for Gentoo package files";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ qyliss ];
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ qyliss ];
   };
 }
