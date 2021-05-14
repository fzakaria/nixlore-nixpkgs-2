From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Fri, 14 May 2021 03:48:15 +0000
Message-ID: <122374.rc632258107@nixpkgs.nixlore.dev>
In-Reply-To: <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r632258107
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,85 @@
> [...]
> +      runHook preInstall
> +
> +      # This uses the install path convention established by nixpkgs maintainers
> +      # for all beam packages. Changing this will break compatibility with other
> +      # builder functions like buildRebar3 and buildErlangMk.
> +      mkdir -p "$out/lib/erlang/lib/${name}-${version}"
> +
> +      # Some packages like db_connectionn will use _build/shared instead of

tiny typo `db_connection` with only one n
