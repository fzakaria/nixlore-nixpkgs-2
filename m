From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Wed, 01 Jun 2022 04:16:28 +0000
Message-ID: <168413.c1143099094@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1143099094
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shit is it writing `FILECMD=/definitely/evil/bin/file` as a hard coded path
into people's source tarballs?

If it is let me know so I can patch.

Or is the issue that `libtoolize` now requires the runtime `coreutils`
store path to match the one used to build `libtool`?

On Sun, May 29, 2022, 2:34 PM Adam Joseph ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/stdenv/common-path.nix
> <https://github.com/NixOS/nixpkgs/pull/168413#discussion_r884315082>:
>
> > @@ -12,4 +12,12 @@
>    pkgs.bash
>    pkgs.patch
>    pkgs.xz.bin
> +
> +  # The `file` command is added here because an enormous number of
> +  # packages have a vendored dependency upon `file` in their
> +  # `./configure` script, due to libtool<=2.4.6, or due to
> +  # libtool>=2.4.7 in which the package author decided to set FILECMD
> +  # when running libtoolize.  In fact, file-5.4.6 *depends on itself*
> +  # and tries to invoke `file` from its own ./configure script.
> +  pkgs.file
>
> a comment like
>
>
> https://github.com/NixOS/nixpkgs/blob/89a3d054790bbcf6c9d73394cd1c541466c5a7c8/pkgs/tools/compression/gzip/default.nix#L7-L10
>
> should be added to file.
>
> #175343 <https://github.com/NixOS/nixpkgs/pull/175343>
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/168413#discussion_r884315082>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AA3ORYTVY5MMOEL35YENJOLVMPBFPANCNFSM5TIUO2GQ>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
