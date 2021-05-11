From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRebar3: use `rebar3 bare compile`
Date: Tue, 11 May 2021 21:59:05 +0000
Message-ID: <122633.rc630568116@nixpkgs.nixlore.dev>
In-Reply-To: <122633.rc630560766@nixpkgs.nixlore.dev>
References: <122633@nixpkgs.nixlore.dev> <122633.rc630560766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122633#discussion_r630568116
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
> @@ -52,29 +49,19 @@ let
> [...]
> -      runHook postConfigure
> -    '';
> -
>      buildPhase = ''
>        runHook preBuild
> -      HOME=. rebar3 compile
> -      ${if compilePorts then ''
> -        HOME=. rebar3 pc compile

My thinking was that if a project used the `pc` configuration with `provider_hooks`, then hopefully it would be sufficient to make `pc` available through the `buildPlugins` argument? I guess what we need to do is find a few packages with native dependencies and test them.

Regarding the rebar3 logic we might be missing out on, I'm also worried about this. From [these docs](https://rebar3.readme.io/docs/plugins) it looks like `compile` depends on `install_deps` which depends on `lock`. I'll look into what those steps do
