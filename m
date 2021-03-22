From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LaTeXML: enable ImageMagick
Date: Mon, 22 Mar 2021 23:27:20 +0000
Message-ID: <117161.rc599141598@nixpkgs.nixlore.dev>
In-Reply-To: <117161.rc598396027@nixpkgs.nixlore.dev>
References: <117161@nixpkgs.nixlore.dev> <117161.rc598396027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117161#discussion_r599141598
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

> assuming that this is mostly an application, not a library.

Yeah, the [documentation](https://dlmf.nist.gov/LaTeXML/manual/usage/) doesn't really suggest you should be using it as a library. The few projects I am aware of use the binaries, I think, not the modules.

> (perhaps might want to toss `texlive.bin.dvipng` in to the PATH as well).

That's a very good idea, I'll do some tests and report back or update the PR. And I'll try again with `texlive.bin.dvisvgm`, I was too busy figuring out ImageMagick to make that work.
