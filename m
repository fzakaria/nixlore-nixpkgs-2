From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Mon, 17 Apr 2023 09:46:07 +0000
Message-ID: <212795.rc1168442365@nixpkgs.nixlore.dev>
In-Reply-To: <212795.rc1166989297@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.rc1166989297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1168442365
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh
> @@ -0,0 +1,18 @@
> [...]
> +    fi
> +
> +    export PYO3_CROSS_LIB_DIR="@pyLibDir@"
> +    export CARGO_BUILD_TARGET=@cargoBuildTarget@
> +    # TODO theoretically setting linker should not be required because it is
> +    # already set in pkgs/build-support/rust/hooks/default.nix but build fails
> +    # on missing linker without this.
> +    export CARGO_TARGET_@cargoLinkerVar@_LINKER=@targetLinker@

I don't understand how not to use `rustPlatform`. How can I access the `cargoSetupHook` unless I am using `buildRustPackage` or through `rustPlatform`? I can't use `buildRustPackage` because this is a Python hook primarily.
