From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bintools-wrapper: support `lld`'s `-flavor` argument
Date: Mon, 26 Jun 2023 08:49:45 +0000
Message-ID: <231960.c1607004326@nixpkgs.nixlore.dev>
In-Reply-To: <231960@nixpkgs.nixlore.dev>
References: <231960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960#issuecomment-1607004326
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can't you folks just make four different `lld-${flavor}` wrappers for the four approved flavors?
> 
> We went down this route first but my understanding is that `rustc` makes this a little more annoying to use; i.e. you have to specify `-C linker` and `-C linker-flavor` because (AIUI) there's no way to nudge `rustc` into using `lld-link` via `-C linker-flavor` (as mentioned in the [docs Alyssa linked](https://doc.rust-lang.org/nightly/rustc/codegen-options/index.html#linker-flavor)).

I'm not quite understanding this.

If that flag needs to go first, and affects all subsequent flags, then it's really part of `argv[0]` and we should just tell LLVM that the linker is this script:

```bash
#!${runtimeShell}
exec lld -C linker-flavor=windows-slashy-flags "$@"
```

Now `lld` is guaranteed to always see `-C linker-flavor=windows-slashy-flags`  as the first two arguments if invoked via this wrapper.

What goes wrong if you simply tell `rustc` that the script above is "the linker"?
