From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LaTeXML: enable ImageMagick
Date: Mon, 22 Mar 2021 23:52:01 +0000
Message-ID: <117161.rc599150660@nixpkgs.nixlore.dev>
In-Reply-To: <117161.rc598396027@nixpkgs.nixlore.dev>
References: <117161@nixpkgs.nixlore.dev> <117161.rc598396027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117161#discussion_r599150660
X-GitHub-Login: stigtsp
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

I think moving it out of `perl-packages.nix` is a good idea if an override, or other non-trivial change is needed. Otherwise it looks OK to me.
