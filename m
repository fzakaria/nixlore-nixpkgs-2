From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stdenv does not error/warning if $out contains links to /build
Date: Mon, 05 Dec 2022 09:19:17 +0000
Message-ID: <204612.c1337010934@nixpkgs.nixlore.dev>
In-Reply-To: <204612@nixpkgs.nixlore.dev>
References: <204612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204612#issuecomment-1337010934
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for warnings, and possibly erroring out on symlinks pointing to /build.

I think failing on *any* `/build` reference in `$out` would create lots of "noise", as commented in `audit-tmpdir.sh` itself:

```
# It might be better to have Nix scan build output for any occurrence
# of $TMPDIR (which would also be good for reproducibility), but at
# the moment that would produce too many spurious errors (e.g. debug
# info or assertion messages that refer to $TMPDIR).
```
