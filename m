From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: make rust jemalloc-sys use nixpkgs jemalloc build
Date: Fri, 20 Oct 2023 09:31:59 +0000
Message-ID: <243324.rc1366726076@nixpkgs.nixlore.dev>
In-Reply-To: <243324.rc1366634185@nixpkgs.nixlore.dev>
References: <243324@nixpkgs.nixlore.dev> <243324.rc1366634185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243324#discussion_r1366726076
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/rust.nix b/pkgs/development/libraries/jemalloc/rust.nix
> @@ -0,0 +1,24 @@
> [...]
> +    "--with-jemalloc-prefix=_rjem_"
> +  ] ++ [
> +    "--with-private-namespace=_rjem_"
> +  ];
> +
> +  setupHook = writeText "setup-hook.sh" ''
> +    export JEMALLOC_OVERRIDE="@out@/lib/libjemalloc${stdenv.hostPlatform.extensions.library}"
> +  '';

The unprefixed variant still needs a `"--with-private-namespace=_rjem_"`, at least for pkgsStatic
