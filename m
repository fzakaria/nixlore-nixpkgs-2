From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Wed, 29 Sep 2021 16:43:00 +0000
Message-ID: <139887.rc718703328@nixpkgs.nixlore.dev>
In-Reply-To: <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev> <139887.patch.a2fa0691038f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r718703328
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -1,141 +1,200 @@
> [...]
> -          ln -sv $i dependencies/common/dictionaries/
> -        done
> +  preConfigure = ''
> +    mkdir dependencies/dictionaries
> +    for dict in ${builtins.concatStringsSep " " dictionaries}; do
> +      for i in "$dict/share/hunspell/"*; do
> +        ln -s $i dependencies/dictionaries/
>        done

Is there a way to configure dictionaries after compilation? I *think* including all dictionaries like that increases closure space significantly but I'm not sure.
