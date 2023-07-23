From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: make rust jemalloc-sys use nixpkgs jemalloc build
Date: Sun, 23 Jul 2023 21:09:33 +0000
Message-ID: <243324.rc1271558247@nixpkgs.nixlore.dev>
In-Reply-To: <243324.patch.27317146f726@nixpkgs.nixlore.dev>
References: <243324@nixpkgs.nixlore.dev> <243324.patch.27317146f726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243324#discussion_r1271558247
X-GitHub-Login: montchr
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

I think I'm probably missing something, but would `export JEMALLOC_SYS_WITH_LG_PAGE=16` not work here?
