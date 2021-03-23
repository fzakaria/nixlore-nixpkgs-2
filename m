From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LaTeXML: enable ImageMagick
Date: Tue, 23 Mar 2021 09:02:33 +0000
Message-ID: <117161.rc599382711@nixpkgs.nixlore.dev>
In-Reply-To: <117161.rc598396027@nixpkgs.nixlore.dev>
References: <117161@nixpkgs.nixlore.dev> <117161.rc598396027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117161#discussion_r599382711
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

Given the exchange about `dvipng` and `dvisvgm`, I have added a short comment defining which dependencies should be added via `wrapProgram`. I can squash everything in a single commit.
