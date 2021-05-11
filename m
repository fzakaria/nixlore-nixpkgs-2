From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mix2nix support
Date: Tue, 11 May 2021 07:52:51 +0000
Message-ID: <122415.rc629932128@nixpkgs.nixlore.dev>
In-Reply-To: <122415.patch.2a08f41802bd@nixpkgs.nixlore.dev>
References: <122415@nixpkgs.nixlore.dev> <122415.patch.2a08f41802bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122415#discussion_r629932128
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rebar3/rebar3-nix-bootstrap b/pkgs/development/tools/build-managers/rebar3/rebar3-nix-bootstrap
> @@ -87,7 +87,7 @@ bootstrap_plugins(#data{plugins = Plugins}) ->
>  -spec bootstrap_libs(#data{}) -> ok.
>  bootstrap_libs(#data{erl_libs = ErlLibs}) ->
>      io:format("Bootstrapping dependent libraries~n"),
> -    Target = "_build/default/lib/",
> +    Target = "_checkout/default/lib/",

`_checkout/default/lib/$APP` is the wrong target path, it should be either `_checkouts/$APP` or `_build/default/lib/$APP`
