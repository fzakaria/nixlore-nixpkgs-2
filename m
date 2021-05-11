From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Tue, 11 May 2021 03:28:14 +0000
Message-ID: <122374.rc629820828@nixpkgs.nixlore.dev>
In-Reply-To: <122374.rc629762739@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev> <122374.rc629762739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#discussion_r629820828
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-bootstrap b/pkgs/development/beam-modules/mix-bootstrap
> @@ -0,0 +1,110 @@
> [...]
> +
> +main(Args) ->
> +    {ok, RequiredData} = gather_required_data_from_the_environment(Args),
> +    ok = bootstrap_libs(RequiredData).
> +
> +%% @doc
> +%% This takes an app name in the standard OTP <name>-<version> format
> +%% and returns just the app name. Why? Because rebar doesn't

The function is definitely copied from the rebar3 bootstrap script. The only question is if it applies to any elixir packages. My intuition is that it probably does. I will try to hunt down an example. If I can't, then this can be deleted.
