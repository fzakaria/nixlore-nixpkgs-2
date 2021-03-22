From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LaTeXML: enable ImageMagick
Date: Mon, 22 Mar 2021 23:33:54 +0000
Message-ID: <117161.rc599144187@nixpkgs.nixlore.dev>
In-Reply-To: <117161.rc598396027@nixpkgs.nixlore.dev>
References: <117161@nixpkgs.nixlore.dev> <117161.rc598396027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117161#discussion_r599144187
X-GitHub-Login: veprbl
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

> > assuming that this is mostly an application, not a library.
> 
> Yeah, the [documentation](https://dlmf.nist.gov/LaTeXML/manual/usage/) doesn't really suggest you should be using it as a library. The few projects I am aware of use the binaries, I think, not the modules.

Formally, there is the documentation for the module https://metacpan.org/pod/LaTeXML
