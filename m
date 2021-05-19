From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Wed, 19 May 2021 14:07:35 +0000
Message-ID: <123535.rc635274263@nixpkgs.nixlore.dev>
In-Reply-To: <123535.rc635233445@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev> <123535.rc635233445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#discussion_r635274263
X-GitHub-Login: talyz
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

This makes sure that `"out"` is always present in the list - the user could supply a list without it, but we always need it. I suppose we could just always add it and run `lib.unique` on the list instead.
