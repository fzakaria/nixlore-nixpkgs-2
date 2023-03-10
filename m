From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pufferpanel: 2.2.0 -> v2.6.6
Date: Fri, 10 Mar 2023 05:26:15 +0000
Message-ID: <220407.rc1131961470@nixpkgs.nixlore.dev>
In-Reply-To: <220407.rc1131819977@nixpkgs.nixlore.dev>
References: <220407@nixpkgs.nixlore.dev> <220407.rc1131819977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220407#discussion_r1131961470
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pufferpanel/default.nix b/pkgs/servers/pufferpanel/default.nix
> @@ -2,23 +2,54 @@
> [...]
> +    })
> +
> +    # Fix errors in tests.
> +    # See https://github.com/PufferPanel/PufferPanel/pull/1241
> +    (fetchpatch {
> +      url = "https://github.com/PufferPanel/PufferPanel/pull/1241/commits/ffd21bce4bff3040c8e3e783e5b4779222e7a3a5.patch";
> +      hash = "sha256-BzGfcWhzRrCHKkAhWf0uvXiiiutWqthn/ed7bN2hR8U=";
> +    })

Thank you for the explanation!

I think a little:
```nix
     # Bump go-sqlite3 version to avoid a C compiler error.
```
…for 1240 would clarify that one, and I think 1241 was a false positive from me reviewing it, sorry :P
