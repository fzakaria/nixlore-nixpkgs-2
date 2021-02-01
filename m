From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Mon, 01 Feb 2021 00:46:44 +0000
Message-ID: <107440.rc567512628@nixpkgs.nixlore.dev>
In-Reply-To: <107440.rc567464013@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev> <107440.rc567464013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#discussion_r567512628
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -0,0 +1,44 @@
> [...]
> +{ name, version, sha256, src, mixEnv ? "prod", debug ? false, meta ? { } }:
> +
> +with stdenvNoCC.lib;
> +
> +stdenvNoCC.mkDerivation ({
> +  name = "mix-deps-${name}-${version}";
> +
> +  phases = [ "configurePhase" "downloadPhase" ];

I also took it from fetch rebar deps https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/beam-modules/fetch-rebar-deps.nix
But I thought it was weird as well.
