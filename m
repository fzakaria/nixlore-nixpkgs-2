From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Fri, 21 May 2021 11:27:55 +0000
Message-ID: <123535.rc636844321@nixpkgs.nixlore.dev>
In-Reply-To: <123535.rc635233445@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev> <123535.rc635233445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#discussion_r636844321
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

Yes, you don't need an `"out"` output, `mkDerivation` uses the first one in the list as the primary one. Some packages call their main output `"bin"` instead, for example. However, we need it, since we're using it to create a combined output of all main outputs (which can vary in name). So, unless we want to change that behavior, we should make sure we always get an `"out"` output.
