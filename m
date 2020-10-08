From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ikiwiki: Fix docutils support
Date: Thu, 08 Oct 2020 14:00:57 +0000
Message-ID: <100033.patch.40a5a4c46ed5@nixpkgs.nixlore.dev>
In-Reply-To: <100033@nixpkgs.nixlore.dev>
References: <100033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100033/commits/40a5a4c46ed512423685f9ab8ae25ec88d675496
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, the rst plugin complains as follows:

    cannot import docutils.core

Also, python3 is needed for the rst plugin to work.
---
 pkgs/applications/misc/ikiwiki/default.nix | 1 +
 pkgs/top-level/all-packages.nix            | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/ikiwiki/default.nix b/pkgs/applications/misc/ikiwiki/default.nix
index c940f824f37a..c97ea3d4b772 100644
--- a/pkgs/applications/misc/ikiwiki/default.nix
+++ b/pkgs/applications/misc/ikiwiki/default.nix
@@ -69,6 +69,7 @@ stdenv.mkDerivation {
       ${lib.optionalString cvsSupport ''--prefix PATH : ${cvsps}/bin ''} \
       ${lib.optionalString subversionSupport ''--prefix PATH : ${subversion.out}/bin ''} \
       ${lib.optionalString mercurialSupport ''--prefix PATH : ${mercurial}/bin ''} \
+      ${lib.optionalString docutilsSupport ''--prefix PYTHONPATH : "$(toPythonPath ${docutils})" ''} \
       ${lib.concatMapStrings (x: "--prefix PATH : ${x}/bin ") extraUtils}
     done
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc1ab0f1c081..f3eaa4536779 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21310,6 +21310,7 @@ in
   ike = callPackage ../applications/networking/ike { };
 
   ikiwiki = callPackage ../applications/misc/ikiwiki {
+    python = python3;
     inherit (perlPackages.override { pkgs = pkgs // { imagemagick = imagemagickBig;}; }) PerlMagick;
   };
 
