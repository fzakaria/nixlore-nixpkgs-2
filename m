From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Wed, 30 Dec 2020 22:31:59 +0000
Message-ID: <107440.rc550345360@nixpkgs.nixlore.dev>
In-Reply-To: <107440.patch.f38079ff9581@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev> <107440.patch.f38079ff9581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#discussion_r550345360
X-GitHub-Login: minijackson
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

There is a nice trick from `buildRustCrate`, in which which `fetchCargoTarball` copies the lock file inside `$out` so that the end derivation can [compare it](https://github.com/NixOS/nixpkgs/blob/d884b2d877cfda8247a6ee49f5c26ba3133c3889/pkgs/build-support/rust/default.nix#L164-L190) and verify if the `cargoSha256` is out of date. Maybe we could do that here?
