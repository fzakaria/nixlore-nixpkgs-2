From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] development/libraries/glibc: work around glibc tuple-parsing bug
Date: Tue, 05 Apr 2022 22:10:34 +0000
Message-ID: <163401.c1089427413@nixpkgs.nixlore.dev>
In-Reply-To: <163401@nixpkgs.nixlore.dev>
References: <163401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163401#issuecomment-1089427413
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that means we can close this.

Yes.

Tracking down exactly what was going on here was harder than I thought, so let me document it.

For the record: this problem was introduced in the early revisions of my PR #161158.  @[Ericson2314](https://github.com/Ericson2314) pointed out [here](https://github.com/NixOS/nixpkgs/pull/161158#pullrequestreview-899144024) that I was missing cases in the "convert this platform to a statically-linked platform" function.  That function had no name at the time, and was copy-pasted into multiple different places; it has since [been refactored as `makeStaticParsedPlatform`](https://github.com/NixOS/nixpkgs/pull/161158/commits/5b63b25d68d0fbf64f14179b81f68d863b5c88ae) and includes the missing cases.

`pkgsStatic.nix` depends on `pkgsStatic.busybox`.  Without the missing cases mentioned above, `pkgsStatic.busybox` will depend on `glibc-static` rather than musl-libc.  The end result is a mishmash of some packages linking against musl and some linking against `glibc-static`.  Mayhem ensues.

Anyways, if this happens again, we know why.
