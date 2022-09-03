From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 03 Sep 2022 18:06:03 +0000
Message-ID: <189539.rc962187180@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc962088790@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc962088790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r962187180
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-npm-deps/default.nix b/pkgs/build-support/node/fetch-npm-deps/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    { name ? "npm-deps"
> +    , src ? null
> +    , srcs ? [ ]
> +    , patches ? [ ]
> +    , sourceRoot ? [ ]
> +    , hash ? ""
> +    , ...
> +    } @ args: stdenv.mkDerivation ({

I think `{ foo ? {} } @ args:` doesn't keep the `{}` for `foo`, `args` removes the default.
