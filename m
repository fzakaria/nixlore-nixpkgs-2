From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Init unixODBCDrivers.msodbcsql17 darwin
Date: Mon, 24 Jul 2023 14:21:44 +0000
Message-ID: <244648.rc1272336607@nixpkgs.nixlore.dev>
In-Reply-To: <244648.rc1271353927@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev> <244648.rc1271353927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648#discussion_r1272336607
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-dylib.sh b/pkgs/build-support/setup-hooks/patch-dylib.sh
> @@ -0,0 +1,55 @@
> [...]
> +# The script is not magical and expects the caller to provide a list of paths
> +# where library dependencies can be found.
> +#
> +# For example if a.dylib depended on /usr/lib/b.dylib, there's a chance the latter
> +# does not actually exist and can be found somewhere in /nix/store/XXX-libb/lib/b.dylib.
> +#
> +# Dependencies:
> +#  - ripgrep

This is supposed to be used in `nativeBuildInputs`, so it shouldn't end up in the runtime deps, only build-time deps. The reason for `rg` was the named capture groups (`(?P<lib>....)`). I find it more legible than `sed`'s numbered backreferences.

You're right though, [`sed` and `grep` are provided in the `stdenv`](https://ryantm.github.io/nixpkgs/stdenv/stdenv/#sec-tools-of-stdenv). TIL. Pity as I think it's time we got standard modern tooling like `rg` and `choose`.

I'll use `sed` and `grep` for now. Cheers.
