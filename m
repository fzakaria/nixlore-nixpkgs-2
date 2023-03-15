From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Wed, 15 Mar 2023 16:56:10 +0000
Message-ID: <221318.rc1137446127@nixpkgs.nixlore.dev>
In-Reply-To: <221318.patch.fd429f5bac9a@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.patch.fd429f5bac9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1137446127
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

This is pretty cool, but going from `${pkgs.matrix-synapse}/bin/synapse` just working to needing some wrapper script to set `PYTHONPATH` is a negative. Could you showcase how one would use this package without NixOS with this change?

Maybe `pkgs.matrix-synapse` could be a functioning matrix-synapse (by wrapping or some other way), and then moving all this stuff into `python3.pkgs.matrix-synapse` could let us keep nixpkgs' way of neatly enclosing runtime dependencies while still keeping this?
