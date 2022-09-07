From: "Jen-Chieh" <jcs090218@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] emacsPackages.yes-no: Use trivialPackage instead of stdenv.mkDerivation
Date: Wed, 07 Sep 2022 17:48:13 +0000
Message-ID: <190159.patch.a2215e904b89@nixpkgs.nixlore.dev>
In-Reply-To: <190159@nixpkgs.nixlore.dev>
References: <190159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190159/commits/a2215e904b8997a4bade3f4924c7cd68883b04cd
X-GitHub-Login: jcs090218
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/yes-no/default.nix        | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/yes-no/default.nix b/pkgs/applications/editors/emacs/elisp-packages/yes-no/default.nix
index d01bd7d2fada..01a50a61df47 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/yes-no/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/yes-no/default.nix
@@ -1,7 +1,8 @@
-{ lib, stdenv, fetchurl }:
+{ lib, fetchurl, trivialBuild }:
 
-stdenv.mkDerivation {
-  name = "yes-no";
+trivialBuild {
+  pname = "yes-no";
+  version = "0";
 
   src = fetchurl {
     url = "https://github.com/emacsmirror/emacswiki.org/blob/185fdc34fb1e02b43759ad933d3ee5646b0e78f8/yes-no.el";
