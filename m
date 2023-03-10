From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pufferpanel: 2.2.0 -> v2.6.6
Date: Fri, 10 Mar 2023 04:55:52 +0000
Message-ID: <220407.rc1131946842@nixpkgs.nixlore.dev>
In-Reply-To: <220407.rc1131819977@nixpkgs.nixlore.dev>
References: <220407@nixpkgs.nixlore.dev> <220407.rc1131819977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220407#discussion_r1131946842
X-GitHub-Login: tie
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

1241 is a minor change that fixes package check phase (running `go test`). There is one test that simply does not compile (likely after some refactoring in PufferPanel), and another with the wrong input (casting `[]T` to `[]string` succeeds if `T` can be cast to `string`, and that’s the case with test data; this patch replaces it with `map` value from the test data).

1240 bumps sqlite3 library so that we have a fix for a false positive from GCC (see https://github.com/mattn/go-sqlite3/issues/822 and https://github.com/mattn/go-sqlite3/issues/803#issuecomment-829462682). I guess we can use `-Wno-return-local-addr`? There are two packages in nixpkgs that do this,
https://github.com/NixOS/nixpkgs/blob/c7a94612a7a5b26dba69cdb87381ef9359d11d93/pkgs/servers/photoprism/backend.nix#L26-L27 https://github.com/NixOS/nixpkgs/blob/c7a94612a7a5b26dba69cdb87381ef9359d11d93/pkgs/servers/misc/navidrome/default.nix#L49

I’m a bit hesitant to do that since [go-sqlite3 v2 release is an accident](https://github.com/mattn/go-sqlite3/blob/85a15a7254f28c81069dbbc51201e5025b5a74bc/README.md?plain=1#L10-L12) that is almost 3 years old and ships with sqlite 3.32.2 while v1.14.16 ships with 3.39.4. Note that it should also be possible to define `USE_LIBSQLITE3` and pass sqlite package as build input, but currently there are no such cases in nixpkgs.
