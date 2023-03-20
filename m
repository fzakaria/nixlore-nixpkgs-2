From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Mon, 20 Mar 2023 22:14:28 +0000
Message-ID: <221318.rc1142727681@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1137446127@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1137446127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1142727681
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

Personally I don't want to invest time into creating a wrapper function. I don't think they're worth the effort, because they are inherently undiscoverable and require separate documentation, that nobody will know where to look for.

The same goes for the `enableFoo` arguments, which I'm dropping in this changeset.
