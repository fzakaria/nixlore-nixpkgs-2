From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Wed, 12 May 2021 02:08:50 +0000
Message-ID: <122374.rc630670241@nixpkgs.nixlore.dev>
In-Reply-To: <122374.rc630642473@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.rc630642473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r630670241
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    MIX_ENV = mixEnv;
> +    MIX_DEBUG = if enableDebugInfo then 1 else 0;
> +    HEX_OFFLINE = 1;
> +
> +    setupHook = attrs.setupHook or
> +      writeText "setupHook.sh" ''
> +      addToSearchPath ERL_LIBS "$1/lib/erlang/lib"

I don't understand how packages would be added to the search path more than once. If multiple packages have same dependency, that dependency would only be installed once and the setupHook would only run once.

I just tested that by adding jason as a dependency for several packages, made each of those packages dependencies of a custom package. Built it. Looked inside `result/nix-support/propagated-build-inputs`. Jason was only listed once.
