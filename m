From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Mon, 20 Mar 2023 21:26:07 +0000
Message-ID: <221318.rc1142693570@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1137446127@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1137446127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1142693570
X-GitHub-Login: mweinelt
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

> There are other reasons to want have working binaries without having to set env variables manually. nixery.dev for example. Or to be compatible with nix sbom tooling.

I would argue that applicatons that evaluate at the sbom should also take a look at the runtime environment as specified in the systemd unit, because lots of things can be injected there.

Not sure what the use case for ad-hoc docker containers would be. So then I have `matrix-synapse` in docker, what now?

Coming back to the original question of the thread:

> This is pretty cool, but going from ${pkgs.matrix-synapse}/bin/synapse just working to needing some wrapper script to set PYTHONPATH is a negative. Could you showcase how one would use this package without NixOS with this change?

By overwriting the package and extending `propagatedBuildInputs`. The negative here is that you will have to build the package from source and run the test suite.

```
nix-repl> :b matrix-synapse.overridePythonAttrs (oldAttrs: { propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ oldAttrs.passthru.optional-dependencies.oidc; })
```

> Maybe pkgs.matrix-synapse could be a functioning matrix-synapse (by wrapping or some other way), and then moving all this stuff into python3.pkgs.matrix-synapse could let us keep nixpkgs' way of neatly enclosing runtime dependencies while still keeping this?

The `python3.pkgs` package set is only intended for libraries, not applications. The relevant part here is, that only applications can use `packageOverrides` to match required dependency versions.

The only way to make the package work in the intended scenario is to modify the `propagatedBuildInputs` as demonstrated above, and generate a package that includes the necessary dependencies.

> Having a standard that applications should work, and their runtime dependencies should be managed and represented by the actual application closure is one of the main selling points of nix for me.

That may be true for plain nixpkgs use, but hard disagree for NixOS use.  The runtime environment will often make or break an application.
