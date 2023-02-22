From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: Add starting bits for OpenBSD cross compile
Date: Wed, 22 Feb 2023 17:36:48 +0000
Message-ID: <217707.rc1114703878@nixpkgs.nixlore.dev>
In-Reply-To: <217707.patch.023212ced577@nixpkgs.nixlore.dev>
References: <217707@nixpkgs.nixlore.dev> <217707.patch.023212ced577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217707#discussion_r1114703878
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/default.nix b/pkgs/os-specific/bsd/openbsd/default.nix
> @@ -0,0 +1,992 @@
> [...]
> +      (fetchOpenBSD "external/bsd/flex" "7.2" "0h98jpfj7vx5zh7vd7bk6b1hmzgkcb757a8j6d9zgygxxv13v43m")
> +      (fetchOpenBSD "sys/sys" "7.2" "0zawhw51klaigqqwkx0lzrx3mim2jywrc24cm7c66qsf1im9awgd")
> +      (fetchOpenBSD "common/include/rpc/types.h" "7.2" "0n2df12mlc3cbc48jxq35yzl1y7ghgpykvy7jnfh898rdhac7m9a")
> +    ] ++ libutil.extraPaths ++ _mainLibcExtraPaths;
> +  });
> +
> +  # HACK: to ensure parent directories exist. This emulates GNU
> +  # install’s -D option. No alternative seems to exist in BSD install.

https://man.openbsd.org/install.1#d
```
-D
    Create all leading components of the target before installing into it.
-d
    Create directories.
    Missing parent directories are created as required.
    This option cannot be used with the -B, -b, -C, -c, -f, -p, or -s options.
```
