From: "mjsir911" <mjsir911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Wed, 19 May 2021 14:18:44 +0000
Message-ID: <123535.rc635284696@nixpkgs.nixlore.dev>
In-Reply-To: <123535.rc635233445@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev> <123535.rc635233445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#discussion_r635284696
X-GitHub-Login: mjsir911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -318,23 +321,46 @@ rec {
> [...]
> +        value = lib.flatten (map (p: p.${output} or []) paths);
> +      };
>        args = removeAttrs args_ [ "name" "postBuild" ]
>          // {
>            inherit preferLocalBuild allowSubstitutes;
> -          passAsFile = [ "paths" ];
> -        }; # pass the defaults
> +          outputs = [ "out" ] ++ secondaryOutputs;

I see! does it ever make sense to have an `outputs` provided to `symlinkJoin` that does not contain `"out"`?

Maybe it would make more sense to have `secondaryOutputs` be an argument to symlinkJoin, and you have a guarantee that you can't ever not include `out` in the outputs
