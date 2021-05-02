From: "Leo Gaskin" <leo.gaskin@le0.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] texlive.bin: Use xpdf provided by TeXLive
Date: Sun, 02 May 2021 20:31:18 +0000
Message-ID: <121535.patch.dbc6e67bb379@nixpkgs.nixlore.dev>
In-Reply-To: <121535@nixpkgs.nixlore.dev>
References: <121535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121535/commits/dbc6e67bb3790949fb8394ad36fd946b34beceb9
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is done because the xpdf provided by Nixpkgs is marked as
insecure.  Granted, the version provided by TeXLive also has these
vulnerabilities, but it might be okay to treat them as irrelevant in
the context of TeX.
---
 pkgs/tools/typesetting/tex/texlive/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 022214e3fe78..0c496318e48b 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -41,7 +41,7 @@ let
     ]
       ++ withSystemLibs [
       # see "from TL tree" vs. "Using installed"  in configure output
-      "zziplib" "xpdf" "mpfr" "gmp"
+      "zziplib" "mpfr" "gmp"
       "pixman" "potrace" "gd" "freetype2" "libpng" "libpaper" "zlib"
     ];
 
