From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rex: install shell completions
Date: Sat, 14 Jan 2023 03:28:15 +0000
Message-ID: <210526.rc1070208549@nixpkgs.nixlore.dev>
In-Reply-To: <210526.patch.702e2477ded7@nixpkgs.nixlore.dev>
References: <210526@nixpkgs.nixlore.dev> <210526.patch.702e2477ded7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210526#discussion_r1070208549
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/rex/default.nix b/pkgs/tools/system/rex/default.nix
> @@ -44,6 +44,18 @@ perlPackages.buildPerlPackage rec {
> [...]
>  
> +  outputs = [ "out" ];
> +
> +  fixupPhase = ''
> +    for sh in bash zsh; do
> +      substituteInPlace ./share/rex-tab-completion.$sh \
> +        --replace 'perl' \
> +          "${pkgs.perl}/bin/perl -I ${pkgs.perlPackages.YAML}/${pkgs.perlPackages.YAML.perlModule.libPrefix}"

`perl.withPackages (ps: [ ps.YAML ])` is more appropriate.
