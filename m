From: "mjsir911" <mjsir911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Thu, 20 May 2021 15:49:48 +0000
Message-ID: <123535.rc636232007@nixpkgs.nixlore.dev>
In-Reply-To: <123535.rc635233445@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev> <123535.rc635233445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#discussion_r636232007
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

:+1: Sounds good. I can foresee some confusion by allowing an `output` without `"out"` (does `mkDerivation` allow the same?), what would the user even expect to happen? 

But it's such an edge case & doesn't make sense anyways, I think is good enough, if not a bit unintuitive.

Thank you for explaining!
