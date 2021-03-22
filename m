From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 22 Mar 2021 02:33:30 +0000
Message-ID: <112477.rc598390447@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r598390447
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -1,26 +1,37 @@
> [...]
> +  MIX_REBAR = "${rebar}/bin/rebar";
> +  MIX_REBAR3 = "${rebar3}/bin/rebar3";
> +  # there is a persistent download failure with absinthe 1.6.3
> +  # those defaults reduce the failure rate
> +  HEX_HTTP_CONCURRENCY = 1;
> +  HEX_HTTP_TIMEOUT = 120;
>  
>    configurePhase = ''

```suggestion
  configurePhase = attrs.configurePhase or ''
    runHook preConfigure
```
