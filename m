From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bintools-wrapper: support `lld`'s `-flavor` argument
Date: Wed, 12 Jul 2023 21:08:40 +0000
Message-ID: <231960.c1633216984@nixpkgs.nixlore.dev>
In-Reply-To: <231960@nixpkgs.nixlore.dev>
References: <231960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960#issuecomment-1633216984
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are confusing `rustc` flags with `lld` flags, you meant `-flavor xxx`.

Thanks, updated:

> > ```shell
> > #!${runtimeShell}
> > exec lld -flavor=link "$@"
> > ```

> > What goes wrong if you simply tell `rustc` that the script above is "the linker"?


> So if we say `-C linker-flavor=lld-link -C linker=themodifiedlinker`, it will do `themodifiedlinker -flavor link $*`, therefore passing `-flavor link` twice.

Simply have the script check for an extra flag and drop it.  Since it's guaranteed to be the first flag this is easy to check for.  Unlike this PR that would:

1. impose no extra complexity burden on unflavored linkers or the rest of nixpkgs.
2. not need to parse and scan the entire list of arguments, since it already knows where the argument-in-need of fixing is (see code comment below).
