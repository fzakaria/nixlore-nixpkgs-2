From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Tue, 09 Mar 2021 15:18:04 +0000
Message-ID: <112477.rc590461432@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc582792886@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc582792886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r590461432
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

The only downside that I can think of, is that it is now allowing people to fetch deps from different Elixir versions. It is a minor issue, as I think it is quite hard to fall in this trap (you have to use different beam packages for `buildMix` and `fetchMixDeps`), otherwise it doesn't add much complexity I think
