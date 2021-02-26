From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 26 Feb 2021 09:56:21 +0000
Message-ID: <112477.rc583518285@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc582792886@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc582792886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r583518285
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -1,8 +1,16 @@
> [...]
> -stdenvNoCC.mkDerivation ({
> +{ name
> +, version
> +, sha256
> +, src
> +, mixEnv ? "prod"
> +, debug ? false
> +, buildEnvVars ? { }

Yes, you you are already allowing everything to be overridable, including environment variables both in attrs, and in `buildEnvVars`. (Note: you could also override something like `configurePhase` in `buildEnvVars`)

The reason I'm suggesting removing `buildEnvVars` is that it is already normal in nixpkgs to override variables directly in the attributes, and it felt weird to me that `buildMix` should be a special case.
