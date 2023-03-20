From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Mon, 20 Mar 2023 21:50:03 +0000
Message-ID: <221318.rc1142711247@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1137446127@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1137446127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1142711247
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

> There are barely any plugins and they are not core functionality

How do you define core functionality? It's probably not necessary to have plugins installed for several auth sources, especially when having local users for instance. 

> The module could use the non-wrapped version.

Where would you draw the line between plugins that are supposed to be part of said package and which aren't? Also, `enable*` flags to toggle some behavior (especially things you don't want to ship by default) are hard to discover.

Wrappers are usually needed to make sure that a program behaves as intended and looking at the changes here this should still be the case. If you need additional things, you may want to use a pattern like `foo.withPlugins f` (see `tree-sitter` for instance which doesn't ship grammars by default or `discourse` that doesn't ship all plugins by default).

I'm not necessarily  saying I want that pattern here (in fact I'd be fine without that as long as the module is good enough), but I want to point out that I'm not really sure if all of that belongs into a wrapper package by default.
