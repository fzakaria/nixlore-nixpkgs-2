From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 25 Feb 2021 12:08:34 +0000
Message-ID: <112477.rc582781269@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc582529332@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc582529332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r582781269
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -1,100 +1,76 @@
> [...]
> -  pkg = self: stdenv.mkDerivation ( attrs // {
> -    name = "${name}-${version}";
> -    inherit version;
> -
> -    dontStrip = true;
> -
> -    inherit src;
> +  overridable = builtins.intersectAttrs { preConfigure = ""; postConfigure = ""; } attrs;

I think the new version with `removeAttrs attrs` is good, this is what I think most builderst do, e.g. the [Rust](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/default.nix#L124) builder and the [Go](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-packages/generic/default.nix#L74) builder. I think this is even enough for setting build time env variables, so for me, we don't need a `buildEnvVars` attribute with the new version.
