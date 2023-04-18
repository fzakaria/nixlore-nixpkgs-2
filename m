From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Tue, 18 Apr 2023 00:13:11 +0000
Message-ID: <212795.rc1169369633@nixpkgs.nixlore.dev>
In-Reply-To: <212795.rc1166989297@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.rc1166989297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1169369633
X-GitHub-Login: ghost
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

> I don't understand how not to use `rustPlatform`.

Let me be more explicit:

> If you need this, it means splicing isn't working right. That's usually caused by referencing ~things~ **rustc and cargo** via `rustPlatform`. Don't do that. Use my next suggestion instead.
