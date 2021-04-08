From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 08 Apr 2021 13:46:34 +0000
Message-ID: <112477.rc609719365@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc609699354@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc609699354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r609719365
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -1,34 +1,49 @@
> [...]
>    '';
>  
>    dontBuild = true;
>  
> -  installPhase = ''
> +  installPhase = attrs.installPhase or ''
> +    runHook preInstall
>      mix deps.get --only ${mixEnv}

`mix deps.compile` is done in the configure phase of the `mixRelease`.
It could be possible to compile dependencies here.
It did not feel natural to have a compilation step into a step to fetch dependencies.
The other concern I had, was that what if you wanted to compile your dependencies in a specific way.

If you wanted to cache the compilation step, you could potentially add another intermediary step.
I have to say I don't know yet the consequences that it would have.
Perhaps it's something that can be tried for 6 months somewhere so we can make a PR about it later?
Curious if anybody has a more definite opinion.
It could be something to ask on an official elixir forum as well.
