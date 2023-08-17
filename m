From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] auctex: remove obsolete texlive attributes
Date: Thu, 17 Aug 2023 19:55:16 +0000
Message-ID: <249803.patch.46af239489f6@nixpkgs.nixlore.dev>
In-Reply-To: <249803@nixpkgs.nixlore.dev>
References: <249803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249803/commits/46af239489f64b8332f8cfd0d6b240d62199bc1b
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/auctex/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/auctex/default.nix b/pkgs/tools/typesetting/tex/auctex/default.nix
index e928608f9e22..b8a6c494838c 100644
--- a/pkgs/tools/typesetting/tex/auctex/default.nix
+++ b/pkgs/tools/typesetting/tex/auctex/default.nix
@@ -1,11 +1,8 @@
 { lib, stdenv, fetchurl, emacs, texlive, ghostscript }:
 
-let auctex = stdenv.mkDerivation ( rec {
-  # Make this a valid tex(live-new) package;
-  # the pkgs attribute is provided with a hack below.
+stdenv.mkDerivation rec {
   pname = "auctex";
   version = "12.3";
-  tlType = "run";
 
   outputs = [ "out" "tex" ];
 
@@ -35,6 +32,4 @@ let auctex = stdenv.mkDerivation ( rec {
     license = licenses.gpl3Plus;
     platforms = platforms.unix;
   };
-});
-
-in auctex // { pkgs = [ auctex.tex ]; }
+}
