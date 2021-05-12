From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRebar3: use `rebar3 bare compile`
Date: Wed, 12 May 2021 16:41:16 +0000
Message-ID: <122633.rc631216664@nixpkgs.nixlore.dev>
In-Reply-To: <122633.rc630560766@nixpkgs.nixlore.dev>
References: <122633@nixpkgs.nixlore.dev> <122633.rc630560766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122633#discussion_r631216664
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

Fortunately it looks like `rebar3 bare compile` still triggers the `provider_hooks`! I tested a few different nif-containing packages below (some use `pc`, others like `katipo` and `jiffy` have their own custom compilation) and it all seems to work, I'm quite surprised actually. So I think we can drop `compilePorts`, at this stage I think if we encounter any packages for which it doesn't work, the best approach would be to fix those specific packages
