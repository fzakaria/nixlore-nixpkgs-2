From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mix2nix support
Date: Mon, 10 May 2021 05:24:24 +0000
Message-ID: <122415.rc629056012@nixpkgs.nixlore.dev>
In-Reply-To: <122415.patch.60b498f1d676@nixpkgs.nixlore.dev>
References: <122415@nixpkgs.nixlore.dev> <122415.patch.60b498f1d676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122415#discussion_r629056012
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-bootstrap b/pkgs/development/beam-modules/mix-bootstrap
> @@ -0,0 +1,108 @@
> [...]
> +        Variable ->
> +            Variable
> +    end.
> +
> +-spec bootstrap_libs(#data{}) -> ok.
> +bootstrap_libs(#data{erl_libs = ErlLibs}) ->
> +    io:format("Bootstrapping dependent libraries~n"),
> +    Target = "_build/prod/lib/",

If MIX_ENV is passed into buildMix as an attribute, then this will need to be dynamic.
