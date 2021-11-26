From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/generic: Fix generic builder lints
Date: Fri, 26 Nov 2021 02:45:16 +0000
Message-ID: <147448.rc757197437@nixpkgs.nixlore.dev>
In-Reply-To: <147448.rc757187819@nixpkgs.nixlore.dev>
References: <147448@nixpkgs.nixlore.dev> <147448.rc757187819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147448#discussion_r757197437
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
> @@ -1,10 +1,12 @@
> +set -o errexit -o noclobber -o nounset

> > Yes, repeated > foos would fail.
>
> You mean by repeated when I redirect twice to foo or also when I redirect to foo and that file was already in the source tarball?

I don't understand what you mean by this. What is that reference to the source tarball? What I'm saying is simply that
```
> foo
[some other code]
> foo
```
will fail.

I think you meant `(set -oeu pipefail)`. Anyway, you're right, `diff <(set -oeu pipefail; set) <(set -ueo pipefail; set)` is empty. TIL.
