From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Sat, 25 Mar 2023 11:20:03 +0000
Message-ID: <221318.rc1148353668@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1137446127@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1137446127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1148353668
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -44,47 +46,93 @@ buildPythonApplication rec {
> [...]
> -  ] ++ lib.optional enableSystemd systemd
> -    ++ lib.optionals enableRedis [ hiredis txredisapi ];
> +  ]
> +  # extras
> +  ++ twisted.optional-dependencies.tls;
>  
> -  nativeCheckInputs = [ mock parameterized openssl ];
> +  passthru.optional-dependencies = with python3.pkgs; {

> > systemd
>
> synapse seems supported on platforms w/o systemd support (see discussion above)

You'd select it by default on platforms which support it

> > redis
>
> We don't even have worker support in nixpkgs and even if it will be at some point, it won't be the default.

This will change soon, and I'd argue some workers are actually reasonable to set up by default in an opinionated setup. But that is a discussion for another day.

> Defaults should IMHO remain the one @mweinelt proposed, but rebuilds will be cheap then so I don't consider this a big deal.

Alright, but at that point we'd be arguing over a closure size reduction of <30MB with the added risks of upstream not testing the full matrix (heh) and a more complex package.

> Personally, I think an option would be to move the PYTHONPATH = ... stuff into a wrapper function in nixpkgs then it can be re-used in alternative modules (IIRC your initial remark). Defaults should IMHO remain the one @mweinelt proposed, but rebuilds will be cheap then so I don't consider this a big deal.

Right, so I see this as essentially:
```nix
matrix-synapse = { matrix-synapse-unwrapped, extras ? [ "postgres" (if available then "systemd" else null) "url-preview" "user-search" ], ...}: let
  matrix-synapse-unwrapped = { ... }:  python3.pkgs.buildPythonApplication {...};
in stdenv.mkDerivation {
  nativeBuildInputs = [ makeWrapper ];
  ...
  buildPhase = ''
  	for b in ${matrix-synapse-unwrapped}/bin/*; do
		makeWrapper \
			--set PYTHONPATH=${makeSearchPathOutput "lib" cfg.package.python.sitePackages [ extrasEnv ];}
			"$b" "$out/bin"
	done;
  '';
  passthru.unwrapped = matrix-synapse-unwrapped;
};
```
Then the module can override the extras without needing loss of functionality for non-nixos
