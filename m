From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 27 Mar 2021 01:20:13 +0000
Message-ID: <112477.rc602649144@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc602145574@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc602145574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r602649144
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,92 @@
> [...]
> +, ...
> +}@attrs:
> +let
> +  overridable = builtins.removeAttrs attrs [ "compileFlags" ];
> +
> +in
> +stdenv.mkDerivation (overridable // {
> +  dontStrip = true;

Ok let me test with my app, post the results and ask other people's advice about it.
