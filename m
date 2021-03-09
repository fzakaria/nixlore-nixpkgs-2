From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Tue, 09 Mar 2021 14:06:12 +0000
Message-ID: <112477.rc590397499@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r590397499
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -56,11 +56,150 @@ Mix functions similarly to Rebar3, except we use `buildMix` instead of `buildReb
> [...]
> +    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
> +  };
> +
> +
> +in packages.buildMix {
> +  inherit src name version mixEnv mixDeps;
> +  # nix will complain and tell you the right value to replace this with
> +  depsSha256 = lib.fakeSha256;

This probably needs to be updated
