From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 01 Apr 2021 20:09:10 +0000
Message-ID: <112477.rc605917075@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r605917075
X-GitHub-Login: afontaine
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

These two calls fail the build if the files are not created, e.g., when trying to build [`elixir-ls`](https://github.com/elixir-lsp/elixir-ls), which relies on a custom mix release task.
