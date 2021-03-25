From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LaTeXML: enable ImageMagick
Date: Thu, 25 Mar 2021 20:16:58 +0000
Message-ID: <117161.rc601810484@nixpkgs.nixlore.dev>
In-Reply-To: <117161.rc598396027@nixpkgs.nixlore.dev>
References: <117161@nixpkgs.nixlore.dev> <117161.rc598396027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117161#discussion_r601810484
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

> I'm somewhat tempted to have this moved out from perl-packages

@veprbl before I open a useless issue/PR, in case I misunderstand `nix-env -u`. Would this change how LaTeXML gets updated?

I gather that `nix-env -u` stops updating LaTeXML when the underlying perl version disappears from nixpkgs. Have I got this right? If that's the case, a derivation with pname `LaTeXML` would make more sense, especially because LaTeXML has a slow release cycle, about once a year. I think I hit this problem last year with perl5.28, I had to uninstall and reinstall to get the update (not entirely sure though – that was too long ago).

I can open an issue for discussion, or directly a PR, _if_ my understanding of versioning is correct. (Also `nix-env -i latexml` would be more user-friendly... but that can be done independently of this.)
