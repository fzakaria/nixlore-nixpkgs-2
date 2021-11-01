From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: use CXX to compile C++, optimize and strip
Date: Mon, 01 Nov 2021 22:22:29 +0000
Message-ID: <143703.c956747597@nixpkgs.nixlore.dev>
In-Reply-To: <143703@nixpkgs.nixlore.dev>
References: <143703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143703#issuecomment-956747597
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash
> 
> Seems the auto strip hook simply use `$STRIP` without flags. Could you test if it work with `$STRIP $out/parser`? This would also strip the `gcc` dependency, but `-x` does not. I don't have a darwin machine for test. If it works, welcome for another PR.

```
# using $STRIP $out/parser
post-installation fixup
strip: error: symbols referenced by indirect symbol table entries that can't be stripped in: /nix/store/6qgdbfd2wnba6ryr155mfvnqzyvv28y3-tree-sitter-tsx-grammar-0.20.0/parser
___maskrune
__DefaultRuneLocale
dyld_stub_binder
builder for '/nix/store/d1h6y1m43grs7lzzlhkxl4awd1gmqnck-tree-sitter-tsx-grammar-0.20.0.drv' failed with exit code 1
```

The ld man page suggests that `-x` is the most stripping.
```
       For dynamic shared libraries, the maximum level of stripping is usually
       -x (to remove all non-global symbols).
```

But I can't see much difference between `strip -x` and not stripping at all. Either way there are two references: CoreFoundation and libcxx, and the size for tsx is ~1mb.

> @thefloweringash can you create a PR with the fix?

Still trying to figure out an appropriate fix.
