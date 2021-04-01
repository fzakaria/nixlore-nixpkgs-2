From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 01 Apr 2021 23:07:45 +0000
Message-ID: <112477.rc605992706@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc605917075@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc605917075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r605992706
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,102 @@
> [...]
> +  fixupPhase = ''
> +    runHook preFixup
> +    rm $out/bin/${pname}.bat # windows file
> +    # contains secrets and should not be in the nix store
> +    # TODO document how to handle RELEASE_COOKIE
> +    # secrets should not be in the nix store.
> +    # This is only used for connecting multiple nodes
> +    rm $out/releases/COOKIE

it's awesome that you are interested in elixir-ls. 
For reference, somebody when through the pain of making a release for it here
https://github.com/hauleth/nix-elixir/blob/master/lib/elixir-ls.nix
Perhaps you can get inspiration from this.
Thanks for the heads up in those calls failing. I'm having a look.
