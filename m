From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 8.9 -> 9.2
Date: Sat, 19 Dec 2020 21:36:40 +0000
Message-ID: <105615.rc546285964@nixpkgs.nixlore.dev>
In-Reply-To: <105615.patch.8100c5a44b20@nixpkgs.nixlore.dev>
References: <105615@nixpkgs.nixlore.dev> <105615.patch.8100c5a44b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105615#discussion_r546285964
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-env.nix b/pkgs/applications/science/math/sage/sage-env.nix
> @@ -129,8 +123,21 @@ writeTextFile rec {
>        ]
>      }'
>      export SAGE_ROOT='${sagelib.src}'
> -    export SAGE_LOCAL='@sage-local@'
> +  '' +
> +    # TODO: is using pythonEnv instead of @sage-local@ here a good

This was one of the places where I wanted feedback. This (along with the sed change) makes environment tests pass, but I wasn't sure if using ${pythonEnv} instead of ${sage-with-env} is a good idea conceptually.

Also, now that I look at this, there's an orthogonal issue: I guess I should keep this as @sage-local@ and adapt sage-with-env.nix's substituteInPlace call with whatever value we decide to use.
