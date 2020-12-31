From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Thu, 31 Dec 2020 03:23:53 +0000
Message-ID: <107440.rc550386096@nixpkgs.nixlore.dev>
In-Reply-To: <107440.rc550345360@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev> <107440.rc550345360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#discussion_r550386096
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  configurePhase = ''
> +    mkdir -p $out/deps
> +    mkdir -p $out/.hex
> +    export HEX_HOME="$out/.hex";
> +    export MIX_HOME="$TEMPDIR/.mix";
> +    export MIX_DEPS_PATH="$out/deps";
> +  '';

Very nice find!
Unless I'm wrong, there is no vendored step here that regenerates a mix.lock.
If I understand correctly, mix fetches dependencies from mix.lock. So there couldn't be a difference.
Happy to be proven wrong here.
