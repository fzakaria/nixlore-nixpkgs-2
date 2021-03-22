From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LaTeXML: enable ImageMagick
Date: Mon, 22 Mar 2021 11:04:18 +0000
Message-ID: <117161.rc598618009@nixpkgs.nixlore.dev>
In-Reply-To: <117161.rc598396027@nixpkgs.nixlore.dev>
References: <117161@nixpkgs.nixlore.dev> <117161.rc598396027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117161#discussion_r598618009
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -10968,6 +10969,11 @@ let
>          shortenPerlShebang "$file"
>        done
>      '';
> +    postInstall = ''
> +      for file in latexmlc latexmlmath latexmlpost ; do
> +        wrapProgram $out/bin/$file --prefix PATH : ${lib.makeBinPath [ pkgs.ghostscript pkgs.potrace ]}

After some thinking, I suggest we override PerlMagick to use imagemagickBig, so that imagemagick is compiled with gslib (ikiwiki is already doing this, for instance); in theory, PerlMagick won't call `gs` anymore and will be a bit faster for postscript operations.

But potrace is a genuine runtime dependency, not a build dependency, my feeling is that it should be treated as such using `wrapProgram`.

If there is a perl specific version of `wrapProgram`, I'd be happy to use that. It seems like the `--argv0` option has no effect when used on perl scripts. It doesn't break anything, but it is ugly to see `.latexmlpost-wrapped` instead of `latexmlpost`.
