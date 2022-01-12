From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2021.20210408 -> 2021.20211227
Date: Wed, 12 Jan 2022 04:46:37 +0000
Message-ID: <154105.rc782705336@nixpkgs.nixlore.dev>
In-Reply-To: <154105.rc782483979@nixpkgs.nixlore.dev>
References: <154105@nixpkgs.nixlore.dev> <154105.rc782483979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154105#discussion_r782705336
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -136,6 +136,8 @@ core = stdenv.mkDerivation rec {
>    + /* doc location identical with individual TeX pkgs */ ''
>      mkdir -p "$doc/doc"
>      mv "$out"/share/{man,info} "$doc"/doc
> +  '' + /* remove manpages for utils that live in texlive.texlive-scripts to avoid a conflict in buildEnv */ ''
> +    (cd "$doc"/doc/man/man1; rm {fmtutil-sys.1,fmtutil.1,mktexfmt.1,mktexmf.1,mktexpk.1,mktextfm.1,texhash.1,updmap-sys.1,updmap.1})

It does fix a regression in `tests.texlive.texdoc`. However the #118757 would require something like
```diff
diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
index 217a862e1c5..1109a73fb5f 100644
--- a/pkgs/test/texlive/default.nix
+++ b/pkgs/test/texlive/default.nix
@@ -109,7 +109,7 @@
   texdoc = runCommand "texlive-test-texdoc" {
     nativeBuildInputs = [
       (with texlive; combine {
-        inherit scheme-infraonly luatex texdoc;
+        inherit scheme-full;
         pkgFilter = pkg: lib.elem pkg.tlType [ "run" "bin" "doc" ];
       })
     ];
```
to cover all cases, and that requires more fixes.
