From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 09 Apr 2021 11:52:19 +0000
Message-ID: <112477.rc610565424@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc609699354@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc609699354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r610565424
X-GitHub-Login: minijackson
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

Thank you so much @schneebyte for providing a minimal example! I was actually investigating this a while ago, and it seemed like the built in pcre2 library in Erlang sometimes doesn't produce deterministic compiled regex data. I feel like with the minimal example, we should be able to report a bug to the Erlang project
