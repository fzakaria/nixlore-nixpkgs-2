From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Mon, 08 Nov 2021 16:17:16 +0000
Message-ID: <141650.rc744882040@nixpkgs.nixlore.dev>
In-Reply-To: <141650.rc743822802@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.rc743822802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r744882040
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/agate/default.nix b/pkgs/servers/gemini/agate/default.nix
> @@ -1,20 +1,23 @@
> [...]
>    };
>  
> -  cargoSha256 = "sha256-NZpqCl37dZUvXmn4Q1Pvbz3LSxk1s0s5x1CBO0POA/4=";
> +  cargoSha256 = "sha256-hPGzTUe9WWUIZd7yuLNtD2wirB8EuhAeoXV7jWZzuQI=";
>  
>    buildInputs = lib.optionals stdenv.isDarwin [ libiconv Security ];
>  
> +  # port collision issues

It's due to the tests trying to use the same port twice at the same time so I imagine on both systems

It looks like 3.1.3 actually fixed that:

> the fix for dual stack listening from 3.1.2 was executed asynchronously and would thus
sometimes fail. starting the listeners on different socket addresses is now synchronous

https://github.com/mbrubeck/agate/releases/tag/v3.1.3
