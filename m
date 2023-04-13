From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix overriding rust flags on musl
Date: Thu, 13 Apr 2023 19:09:51 +0000
Message-ID: <221413.c1507482650@nixpkgs.nixlore.dev>
In-Reply-To: <221413@nixpkgs.nixlore.dev>
References: <221413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221413#issuecomment-1507482650
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~> The issue is that Cargo does not have a proper way of specifying this, without breaking the RUSTFLAGS environment variable.~

~But then doesn't this PR therefore break `RUSTFLAGS` on musl?  That's why I'm confused: why can't all the platforms do what musl does?~

Nevermind, I misread [this](https://github.com/NixOS/nixpkgs/pull/221413/files#diff-1831f0a9016aa69f0ea5527b0db4743690489c81e0a72e8a0b41406f70d37d54) as affecting things built by cargo rather than the build of cargo itself.

> Honestly we should eventually wrap the rustc or something, so that our flags are used even for other build systems than cargo, and "just work" transparently.
> But nobody has figured this out yet.

I might be interested in taking this up.

Is there a reason why this is any more difficult than `NIX_CFLAGS_COMPILE`?  It looks like cargo (thankfully) interfaces with `rustc` via ordinary `exec()` rather than some private API.
