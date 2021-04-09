From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 09 Apr 2021 00:40:04 +0000
Message-ID: <112477.rc610237509@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc609699354@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc609699354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r610237509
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

@schneebyte thanks for the answer here. I kept on thinking about this.
Do you mean to say that mix deps.compile will produce something different based on the configuration?
I'm just wondering what is producing the non-deterministic behavior, is it some input that we can pass in? Or is it that no matter what we pass in, we will never get deterministic output?
