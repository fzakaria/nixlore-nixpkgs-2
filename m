From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: make rust jemalloc-sys use nixpkgs jemalloc build
Date: Wed, 18 Oct 2023 13:12:30 +0000
Message-ID: <243324.rc1363856920@nixpkgs.nixlore.dev>
In-Reply-To: <243324.rc1355758722@nixpkgs.nixlore.dev>
References: <243324@nixpkgs.nixlore.dev> <243324.rc1355758722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243324#discussion_r1363856920
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/rust.nix b/pkgs/development/libraries/jemalloc/rust.nix
> @@ -0,0 +1,34 @@
> [...]
> +  postFixup = ''
> +    touch $out/rust-jemalloc
> +  '';
> +
> +  setupHook = writeText "setup-hook.sh" ''
> +    addRustJemalloc () {
> +      if test -f "$1/rust-jemalloc"; then
> +        export JEMALLOC_OVERRIDE="$1/lib/libjemalloc${stdenv.hostPlatform.extensions.library}"

Indeed we can. done.
