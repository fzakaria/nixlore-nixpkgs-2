From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRebar3: use `rebar3 bare compile`
Date: Tue, 11 May 2021 21:44:03 +0000
Message-ID: <122633.rc630560766@nixpkgs.nixlore.dev>
In-Reply-To: <122633.patch.02ddfcc775e2@nixpkgs.nixlore.dev>
References: <122633@nixpkgs.nixlore.dev> <122633.patch.02ddfcc775e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122633#discussion_r630560766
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

I believe that removal of this and use of `rebar3 bare compile` will break projects which use the recommended rebar3 NIF/port compilation mechanism as described here: https://github.com/blt/port_compiler#use-in-your-project

Previously one could set `compilePorts` to true and the ports would have been force-compiled. If `compilePorts` is not set, the hooks in `rebar.config` could have triggered to compile them. Now both mechanisms are gone.

I suspect that if we ditch `rebar3 compile` we'll be forced to reproduce a lot of rebar3's logic, while in reality we want to replace just the dependency fetching part (or any other network-using functionality).
