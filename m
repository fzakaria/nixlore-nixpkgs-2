From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Wed, 19 Apr 2023 21:45:29 +0000
Message-ID: <227145.rc1171884473@nixpkgs.nixlore.dev>
In-Reply-To: <227145.patch.7a10de4a3701@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.patch.7a10de4a3701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1171884473
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -27,17 +27,16 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "google";
>      repo = pname;
> -    # google/jax contains tags for jax and jaxlib. Only use jax tags!
> -    rev = "refs/tags/${pname}-v${version}";
> -    hash = "sha256-UJzX8zP3qaEUIV5hPJhiGiLJO7k8p962MHWxIHDY1ZA=";
> +    rev = "jax-v${version}";

please don't change `rev` and its associated comment. nixpkgs as a whole is trying to move towards specifying refs/tags/... for everything since there can be name collisions between branches and tags.
