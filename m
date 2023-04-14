From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Fri, 14 Apr 2023 15:36:53 +0000
Message-ID: <212795.rc1166989297@nixpkgs.nixlore.dev>
In-Reply-To: <212795.patch.9d663f7fcd1f@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.patch.9d663f7fcd1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1166989297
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

```suggestion
```

If you need this, it means splicing isn't working right.  That's usually caused by referencing things via `rustPlatform`.  Don't do that.  Use my next suggestion instead.
