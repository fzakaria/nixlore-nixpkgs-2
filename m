From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: Add starting bits for OpenBSD cross compile
Date: Sun, 12 Mar 2023 22:42:27 +0000
Message-ID: <217707.rc1133335416@nixpkgs.nixlore.dev>
In-Reply-To: <217707.patch.023212ced577@nixpkgs.nixlore.dev>
References: <217707@nixpkgs.nixlore.dev> <217707.patch.023212ced577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217707#discussion_r1133335416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/openbsd/default.nix b/pkgs/os-specific/bsd/openbsd/default.nix
> @@ -0,0 +1,894 @@
> [...]
> +      (fetchOpenBSD "lib/libc/gen/fts.c" "7.2" "1a8hmf26242nmv05ipn3ircxb0jqmmi66rh78kkyi9vjwkfl3qn7")
> +      (fetchOpenBSD "lib/libc/include/namespace.h" "7.2" "0kksr3pdwdc1cplqf5z12ih4cml6l11lqrz91f7hjjm64y7785kc")
> +      (fetchOpenBSD "lib/libc/gen/fts.3" "7.2" "1asxw0n3fhjdadwkkq3xplfgqgl3q32w1lyrvbakfa3gs0wz5zc1")
> +    ];
> +    skipIncludesPhase = true;
> +    buildPhase = ''
> +      "$CC" -c -Iinclude -Ilib/libc/include lib/libc/gen/fts.c \
> +          -o lib/libc/gen/fts.o

```suggestion
        -o lib/libc/gen/fts.o
```
