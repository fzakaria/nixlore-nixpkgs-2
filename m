From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cbc: 2.10.3 -> 2.10.4
Date: Sat, 13 Feb 2021 23:44:30 +0000
Message-ID: <112951.rc575728582@nixpkgs.nixlore.dev>
In-Reply-To: <112951.patch.aadc742643d8@nixpkgs.nixlore.dev>
References: <112951@nixpkgs.nixlore.dev> <112951.patch.aadc742643d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112951#discussion_r575728582
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
> @@ -1,30 +1,71 @@
> [...]
> +      UNIX_PROTOBUF_DIR=${protobuf}
> +      UNIX_CBC_DIR=${cbc}
> +      USE_SCIP=OFF
>      EOF
> +
> +    # bzip2 is required in one of the tests but not on the link line
> +    substituteInPlace makefiles/Makefile.unix.mk \
> +      --replace 'ZLIB_LNK = -lz' 'ZLIB_LNK = -lz -lbz2'

Is this perhaps a function of our `cbc` being linked with bzip2, while the upstream bundled one that we don’t use is configured with `--disable-bzlib`?
