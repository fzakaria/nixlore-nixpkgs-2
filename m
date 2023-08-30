From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Wed, 30 Aug 2023 21:06:03 +0000
Message-ID: <252047.rc1310824694@nixpkgs.nixlore.dev>
In-Reply-To: <252047@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#discussion_r1310824694
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
> @@ -2,54 +2,69 @@
> [...]
> +      else
> +        ''
> +          makeQtWrapper ${rstudio}/bin/rstudio $out/bin/rstudio \
> +            --set R_PROFILE_USER $out/$fixLibsR
> +        '')
> +    );
> +in
> +symlinkJoin {

Quarto needs to be in the user's path, otherwise RStudio gives a warning. Since quarto is  a dep, and it's in the nix store anyway, it's not costly to link it in the path
