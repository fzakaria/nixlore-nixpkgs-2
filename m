From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 25 Feb 2021 04:01:25 +0000
Message-ID: <112477.rc582529332@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r582529332
X-GitHub-Login: happysalada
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

I don't really like what I am doing here, if anybody has a better idea I'm open.
Basically, I just want to allow some attributes to be overriden.
