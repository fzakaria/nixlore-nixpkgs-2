From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Tue, 11 May 2021 01:01:23 +0000
Message-ID: <122374.rc629776977@nixpkgs.nixlore.dev>
In-Reply-To: <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r629776977
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +    setupHook = attrs.setupHook or
> +      writeText "setupHook.sh" ''
> +        addToSearchPath ERL_LIBS "$1/lib/erlang/lib"
> +      '';
> +
> +    inherit buildInputs;
> +    propagatedBuildInputs = [ hex elixir ] ++ beamDeps;

We should definitely remove this `[ hex elixir ] ++` part. I don't think we want symlinks to hex and elixir everywhere.
