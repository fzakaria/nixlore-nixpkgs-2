From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Fri, 24 Mar 2023 23:17:42 +0000
Message-ID: <221318.rc1148138556@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1137446127@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1137446127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1148138556
X-GitHub-Login: Ma27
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

> systemd

synapse seems supported on platforms w/o systemd support (see discussion above)

> redis

We don't even have worker support in nixpkgs and even if it will be at some point, it won't be the default.

> They are, but I'd argue this incantation:

That shouldn't be needed at all, the optional dependencies only need to be available in PYTHONPATH, also that'll save you a rebuild.

> [modules](https://matrix-org.github.io/synapse/latest/modules/index.html) however would also need to be considered...

Correct, but I think that this is a good first step in the right direction :) 

Personally, I think an option would be to move the `PYTHONPATH = ...` stuff into a wrapper function in `nixpkgs` then it can be re-used in alternative modules (IIRC your initial remark). Defaults should IMHO remain the one @mweinelt proposed, but rebuilds will be cheap then so I don't consider this a big deal.
