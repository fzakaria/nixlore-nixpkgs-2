From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: make rust jemalloc-sys use nixpkgs jemalloc build
Date: Mon, 24 Jul 2023 07:36:53 +0000
Message-ID: <243324.rc1271865161@nixpkgs.nixlore.dev>
In-Reply-To: <243324.rc1271558247@nixpkgs.nixlore.dev>
References: <243324@nixpkgs.nixlore.dev> <243324.rc1271558247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243324#discussion_r1271865161
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/rust.nix b/pkgs/development/libraries/jemalloc/rust.nix
> @@ -0,0 +1,22 @@
> [...]
> +  postFixup = ''
> +    touch $out/rust-jemalloc
> +  '';
> +
> +  setupHook = writeText "setup-hook.sh" ''
> +    addRustJemalloc () {
> +      if test -f "$1/rust-jemalloc"; then
> +        export JEMALLOC_OVERRIDE="$1/lib/libjemalloc${stdenv.hostPlatform.extensions.library}"

If you look at the options passed `pkgs/development/libraries/jemalloc/default.nix`, they are applying more fixes specifically for arm 32-bit, x86 darwin, and enabling up to 64K pagesize.
We could pass all of these options, but  then it gets more complicated to keep them in sync, compared to just one JEMALLOC_OVERRIDE.
