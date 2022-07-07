From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mktexlsr not available on PATH
Date: Thu, 07 Jul 2022 15:22:21 +0000
Message-ID: <180475.c1177783945@nixpkgs.nixlore.dev>
In-Reply-To: <180475@nixpkgs.nixlore.dev>
References: <180475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180475#issuecomment-1177783945
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is supposed to be handled by logic in
https://github.com/NixOS/nixpkgs/blob/0874b00cd83335f760b9f6dac9b7f5c7b44a3d57/pkgs/tools/typesetting/tex/texlive/combine.nix#L241-L253

A possible fix might be:
```diff
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index c99face8d7d..e8aca2e4a36 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -136,6 +136,7 @@ core = stdenv.mkDerivation rec {
             tex4ht/htxetex.sh
             tex4ht/mk4ht.pl
             tex4ht/xhlatex.sh
+            texlive/mktexlsr.pl
           '';
       in
         ''
```
Strangely, the mktexlsr is present scripts.lst, but without the .pl extension. This could be an upstream bug.
