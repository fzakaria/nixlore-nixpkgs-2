From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2021.20210408 -> 2021.20211227
Date: Tue, 11 Jan 2022 19:59:52 +0000
Message-ID: <154105.rc782483979@nixpkgs.nixlore.dev>
In-Reply-To: <154105.patch.9fcb1258a85c@nixpkgs.nixlore.dev>
References: <154105@nixpkgs.nixlore.dev> <154105.patch.9fcb1258a85c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154105#discussion_r782483979
X-GitHub-Login: xworld21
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

@veprbl does this fix #118757 for good?
