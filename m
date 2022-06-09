From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Pull tools into PATH
Date: Thu, 09 Jun 2022 22:44:00 +0000
Message-ID: <176158.r1002079155@nixpkgs.nixlore.dev>
In-Reply-To: <176158@nixpkgs.nixlore.dev>
References: <176158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176158#pullrequestreview-1002079155
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for the delay, I'm still not sure about these links (if there's no deprecation warning it's always going to be a hard call to remove the links later imo -- even if I agree without giving a window for migration it's even worse so it's not a reason not to do it)

Adding a wrapper is probably overkill although it wouldn't be that hard (untested):
```
#!/bin/sh

BINDIR="$(dirname "$0")/../../../bin"
TOOL="$BINDIR/$(basename "$0")"
if ! [ -e "$TOOL" ]; then
    echo "No such tool $TOOL"
    exit 1
fi

echo "Using share/bpftrace/tools/*.bt is deprecated and will be removed, use script in PATH instead" >&2

exec "$TOOL" "$@"
```
with scripts moved to bin, and a link to this (defined as pkgs.writeScript or whatever) for compat?

But, yeah, well, overkill.

Regardless of deprecation warning, this is still better than what we have in all aspects so +1.

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
