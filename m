From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRebar3: use `rebar3 bare compile`
Date: Tue, 11 May 2021 22:06:06 +0000
Message-ID: <122633.rc630571276@nixpkgs.nixlore.dev>
In-Reply-To: <122633.rc630560766@nixpkgs.nixlore.dev>
References: <122633@nixpkgs.nixlore.dev> <122633.rc630560766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122633#discussion_r630571276
X-GitHub-Login: gleber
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

I agree that packages should use the hooks, but IIRC a lot of packages in hex.pm in ~2015 did not do that in practice. Also the `provider_hooks` recommended in the `port_compiler` README won't trigger for `rebar3 bare compile`, since it is not the `rebar3 compile` which everyone sets the hooks for.

Do you know if we can use `rebar3 bare compile` and `rebar3 pc compile` together at all? If so, maybe keeping `compilePorts` flag as an option might be a good middle ground.

IMO the best solution is to introduce a `REBAR3_HERMETIC` flag of sorts into upstream of rebar3 so we can use it. I tried and failed to convince rebar maintainers to make it so.

Second best might be to maintain an always-included rebar3 patch, so that we can set the flag only inside of `buildRebar3`.
