From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 08 Mar 2021 06:15:20 +0000
Message-ID: <112477.rc589191070@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc582792886@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc582792886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r589191070
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -1,8 +1,16 @@
> [...]
> -stdenvNoCC.mkDerivation ({
> +{ name
> +, version
> +, sha256
> +, src
> +, mixEnv ? "prod"
> +, debug ? false
> +, buildEnvVars ? { }

I think passing fetchMixDeps explicitly might be actually a good idea. For example this allows to easier override the project. It also makes it easier to understand how the mechanics works, while buildRustPackage/buildGoModule are sometimes cumbersome. The disadvantage so is that requires slightly more boilercode but it also allows us to easier replace fetchMixDeps in future with something that is not a fixed input derivation. What do you think?
