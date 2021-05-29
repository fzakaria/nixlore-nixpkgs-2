From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 16:43:40 +0000
Message-ID: <124866.rc641958980@nixpkgs.nixlore.dev>
In-Reply-To: <124866.rc641944974@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev> <124866.rc641944974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#discussion_r641958980
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -20,12 +20,14 @@
> [...]
> -
>      in
>      {
>        lib = lib.extend (final: prev: {
> +        inherit (import ./lib/flake-utils.nix {
> +          nixpkgs = self;
> +          inherit systems;
> +        }) eachSystem eachDefaultSystem;

Do you mean `forSystem`? I am not a haskell person like the most of us. I would understand `mapSystems` instead of `eachSystem` but `forSystem` does not sound intuitive.
