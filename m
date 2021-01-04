From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Mon, 04 Jan 2021 00:38:23 +0000
Message-ID: <107440.rc551076311@nixpkgs.nixlore.dev>
In-Reply-To: <107440.rc550345360@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev> <107440.rc550345360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#discussion_r551076311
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

Just to summarize and make sure we are on the same page.
There is only a single mix.lock and mix will get the related packages.
Nix will check that the provided sha256 matches against the dependency that are being fetched.
This can be tested with the instructions on this PR. Upon first fetch, nix will complain about the sha256
