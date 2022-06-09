From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Pull tools into PATH
Date: Thu, 09 Jun 2022 23:54:39 +0000
Message-ID: <176158.c1151724937@nixpkgs.nixlore.dev>
In-Reply-To: <176158@nixpkgs.nixlore.dev>
References: <176158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176158#issuecomment-1151724937
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the delay, I'm still not sure about these links (if there's no deprecation warning it's always going to be a hard call to remove the links later imo -- even if I agree without giving a window for migration it's even worse so it's not a reason not to do it)
> 
> Adding a wrapper is probably overkill although it wouldn't be that hard (untested):
> 
> ```
> #!/bin/sh
> 
> BINDIR="$(dirname "$0")/../../../bin"
> TOOL="$BINDIR/$(basename "$0")"
> if ! [ -e "$TOOL" ]; then
>     echo "No such tool $TOOL"
>     exit 1
> fi
> 
> echo "Using share/bpftrace/tools/*.bt is deprecated and will be removed, use script in PATH instead" >&2
> 
> exec "$TOOL" "$@"
> ```
> 
> with scripts moved to bin, and a link to this (defined as pkgs.writeScript or whatever) for compat?
> 
> But, yeah, well, overkill.

I don't see any value in such a wrapper.

> Regardless of deprecation warning, this is still better than what we have in all aspects so +1.

Either symlink tools into scope and leave the original scripts in their original paths, causing no harm/churn whatsoever.
Or move scripts into bin, maybe put a line into release notes, and be done with it.

Also, `bptrace` changes most certainly apply to `bcc` as well in nixpkgs: same upstream, same directory/hile structure, but our `bcc` package already symlinks tools and this PR does the same (albeit in a much simpler way) to `bpftrace`.
