From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: resolve/uniq symlinks before stripping
Date: Sun, 30 Jul 2023 15:30:59 +0000
Message-ID: <246164.rc1278583140@nixpkgs.nixlore.dev>
In-Reply-To: <246164.rc1278581566@nixpkgs.nixlore.dev>
References: <246164@nixpkgs.nixlore.dev> <246164.rc1278581566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246164#discussion_r1278583140
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
> @@ -68,6 +68,11 @@ stripDirs() {
>          striperr="$(mktemp 'striperr.XXXXXX')"
>          # Do not strip lib/debug. This is a directory used by setup-hooks/separate-debug-info.sh.
>          find $paths -type f -a '!' -path "$prefix/lib/debug/*" -print0 |
> +            # Make sure we process files under symlinks only once. Otherwise
> +            # 'strip` can corrupt files when writes to them in parallel:
> +            #   https://github.com/NixOS/nixpkgs/issues/246147#issuecomment-1657072039
> +            xargs -r -0 -n1 -- realpath -z | uniq -z |

Oh, great catch! I mainly tested on the libraries, which usually go woth `.so / so.1.2.3` in succession.

Changed to `sort -u -z`.

Thank you!
