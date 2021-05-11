From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Tue, 11 May 2021 00:10:43 +0000
Message-ID: <122374.rc629760270@nixpkgs.nixlore.dev>
In-Reply-To: <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r629760270
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  bootstrapper = ./mix-bootstrap;
> +
> +  pkg = self: stdenv.mkDerivation ( attrs // {
> +    name = "${name}-${version}";
> +    inherit version;
> +
> +    dontStrip = true;

If we could find the explanation again I would add a comment here too.
Somebody was explaining why erlang binaries should never be stripped.
At least what I remember is that it doesn't do anything, so maybe just adding a comment like
`Stripping doesn't work on beam binaries`
