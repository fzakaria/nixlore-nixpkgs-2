From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 15 Feb 2021 18:16:35 +0000
Message-ID: <112477.rc576362009@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r576362009
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -56,11 +56,65 @@ Mix functions similarly to Rebar3, except we use `buildMix` instead of `buildReb
> [...]
> +  inherit src;
> +  depsPreConfigure = ''
> +    # if you have build time environment variable add them here
> +    export MY_ENV_VAR="my_value";
> +  '';
> +  preConfigure = ''
> +    # if you have build time environment variable add them here
> +    export MY_ENV_VAR="my_value";

Is this the same as the one in the section above? So build environment variables must be exported in both steps? You can make them available to all steps by sending them to the underlying mkDerivation as Nix variables such as `MY_ENV_VAR = "my_value";`. You could add an attribute set that you include in the args sent to mkDerivation to make it clearer.
