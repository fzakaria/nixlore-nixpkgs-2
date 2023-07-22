From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Init unixODBCDrivers.msodbcsql17 darwin
Date: Sat, 22 Jul 2023 22:13:56 +0000
Message-ID: <244648.rc1271353927@nixpkgs.nixlore.dev>
In-Reply-To: <244648.patch.96636058993a@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev> <244648.patch.96636058993a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648#discussion_r1271353927
X-GitHub-Login: toonn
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

Seems unnecessary to rely on ripgrep over grep for this. That would add a dependency on Rust to every package using this. Aren't grep and sed part of the stdenv?

The fewer dependencies the more likely this can be used during bootstrap of the stdenv.
