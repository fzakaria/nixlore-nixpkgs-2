From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Fri, 15 Sep 2023 00:11:16 +0000
Message-ID: <252047.rc1326639025@nixpkgs.nixlore.dev>
In-Reply-To: <252047.rc1310824694@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev> <252047.rc1310824694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#discussion_r1326639025
X-GitHub-Login: jbedo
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

Let it give the warning. This will cause confusion if the quartos are different.
