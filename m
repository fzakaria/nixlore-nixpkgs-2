From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Wed, 24 Feb 2021 08:34:38 +0000
Message-ID: <112477.rc581754843@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc576362009@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc576362009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r581754843
X-GitHub-Login: happysalada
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

I added a buildEnvVars attribute. Trying to merge this and the default attrs resulted in an error, so I have removed the merging of the attrs with the rest of the variables for mkDerivation. What changes is that you can't override as easily steps for the derivartion. Here in particular, the preConfigure hook is not overridable anymore from passed attrs. It looses a bit of flexibility. Not sure how to proceed otherwise.
