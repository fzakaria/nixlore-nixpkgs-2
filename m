From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 12 Mar 2021 15:52:32 +0000
Message-ID: <112477.rc593275151@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r593275151
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -56,11 +56,152 @@ Mix functions similarly to Rebar3, except we use `buildMix` instead of `buildReb
> [...]
> +    environment = {
> +      # RELEASE_TMP is used to write the state of the
> +      # VM configuration when the system is running
> +      # it needs to be a writable directory
> +      RELEASE_TMP = working_directory;
> +      # can be generated in an elixir console with
> +      # Base.encode32(:crypto.strong_rand_bytes(32))
> +      RELEASE_COOKIE = "my_cookie";

I'm not sure those variables should be in the unit file: for the `RELEASE_TMP` variable, I think I recall it being useful for the `daemon` and `eval` commands, which can be used outside of the service. For the `RELEASE_COOKIE`, I don't think it should be world-readable in the nix store, and is also used outside of the service for controlling a running elixir project, for example. If you do not mind, since I will be making a PR for generically overriding the `runtime.exs` file, I can also add the wrapper that sets RELEASE_TMP and RELEASE_COOKIE in that same function, like I did partially [here](https://github.com/minijackson/nixpkgs/blob/9f34df8ff5997adc6301f897b070ab2ea357a64f/nixos/modules/services/web-apps/mobilizon.nix#L38-L39)
