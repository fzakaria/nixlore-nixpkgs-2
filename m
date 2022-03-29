From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.treeo: 0.4.0 -> 0.0.9
Date: Tue, 29 Mar 2022 20:42:40 +0000
Message-ID: <159933.rc837894280@nixpkgs.nixlore.dev>
In-Reply-To: <159933.rc805494847@nixpkgs.nixlore.dev>
References: <159933@nixpkgs.nixlore.dev> <159933.rc805494847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159933#discussion_r837894280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treeo/default.nix b/pkgs/development/python-modules/treeo/default.nix
> @@ -4,41 +4,41 @@
> [...]
>    nativeBuildInputs = [
>      poetry-core
>    ];
>  
>    # jax is not declared in the dependencies, but is necessary.
>    propagatedBuildInputs = [
>      jax
> +    jaxlib

Normally we use upstreams requirements as a good recommendations but many python packages use the wrong requires or force linters we don't want. If that package is required for this package to work correct then it can be propagated even if upstream has done something different.
