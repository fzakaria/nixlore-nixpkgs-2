From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discussion about PIE and golang
Date: Sun, 22 Jan 2023 23:07:05 +0000
Message-ID: <211951.c1399634499@nixpkgs.nixlore.dev>
In-Reply-To: <211951@nixpkgs.nixlore.dev>
References: <211951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211951#issuecomment-1399634499
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is enabled by default for musl, because it can be. We generally want this hardening option, just that nobody ever got it working in nixpkgs with glibc. I tried to enable it in the glibc package set, but it fails early on.

> I wouldn't say that.
> It is mostly explicitly disabled for the build of build tools like gcc, ghc, binutils.

My point was it doesn't seem like an isolated issue. It doesn't work with glibc but it doesn't seem like it really work with musl either? Are we just perpetuating a problem by disabling it in `go` when really it just shouldn't be enabled in stdenv?

> Otherwise it is enabled for almost all packages.

Don't see that this means much really unless they're known to be working?

___

So looks like pie was enabled for musl in nov 2018 (6d531f354155043518a59161f42f24f5918e76ab) as a workaround, was disabled soon after for binutils, gcc, glibc and ghc. 2e2afa1943a69cef6abb96a8552ddafd06f9bbd4 db0abe98bfa7adad39912edad44743de030f8300 6ebb2c385bc0e1d192ba3e102d67f10ada4f15cb

It's been disabled in `haskellPackages`, now that we're trying to do the same for `go` it doesn't seem like we're actually addressing the problem that pie itself may be problematic.
