From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 08 Apr 2021 15:46:14 +0000
Message-ID: <112477.rc609841772@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc609699354@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc609699354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r609841772
X-GitHub-Login: afontaine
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

Oh right, I forgot about the config part of things :thinking: 

bummer :disappointed:
