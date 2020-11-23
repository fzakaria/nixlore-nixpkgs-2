From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-erlang-mk: add support for buildFlags, preserve buildInputs
Date: Mon, 23 Nov 2020 08:39:34 +0000
Message-ID: <97984.rc528539106@nixpkgs.nixlore.dev>
In-Reply-To: <97984.patch.8ddc83c67fb5@nixpkgs.nixlore.dev>
References: <97984@nixpkgs.nixlore.dev> <97984.patch.8ddc83c67fb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97984#discussion_r528539106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-erlang-mk.nix b/pkgs/development/beam-modules/build-erlang-mk.nix
> @@ -39,9 +40,13 @@ let
> [...]
>      else setupHook;
>  
> -    buildInputs = [ erlang perl which gitMinimal wget ];
> +    buildInputs = buildInputs ++ [ erlang perl which gitMinimal wget ];
>      propagatedBuildInputs = beamDeps;
>  
> +    buildFlags = [ "SKIP_DEPS=1" ]
> +      ++ lib.optional (enableDebugInfo || erlang.debugInfo) ''ERL_OPTS="$ERL_OPTS +debug_info"''

I am not to much into erlang but for a release build it sounds suspicious to have debug info on.
