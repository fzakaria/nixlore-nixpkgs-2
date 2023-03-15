From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Wed, 15 Mar 2023 18:29:16 +0000
Message-ID: <221318.rc1137580050@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1137446127@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1137446127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1137580050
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

>Allowing users to rely on the cached package is inherently incompatible with including a wrapper for optional dependencies

1. The module could use the non-wrapped version.
1. Building a wrapper is very common and should not be compared with building the whole package

>In fact the module already relies on the PYTHONPATH for installing plugins, that is only provided through the module.

There are barely any plugins and they are not _core_ functionality

>Lastly I don't think running synapse from a terminal window is a valid use case except for debugging. In which case replicating the PYTHONPATH from the systemd unit would be a straight forward way to go.

There are other reasons to want have working binaries without having to set env variables manually. https://nixery.dev/ for example. Or to be compatible with nix sbom tooling.


Having a standard that applications should work, and their runtime dependencies should be managed and represented by the actual application closure is one of the main selling points of nix for me.
