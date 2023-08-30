From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Wed, 30 Aug 2023 08:16:01 +0000
Message-ID: <127902.c1698705432@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1698705432
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, the generation of NSConcreteGlobalBlock in stack literals is intentional and depends on `__attribute__((noescape))`.

I don't think that's totally right -- `__attribute__((noescape))` is just a way for the programmer to say "trust me" to the compiler, to force the compiler to optimize as if it's a temporary. But there are also `noescape` blocks that aren't explicitly labeled as such, as far as I understand it.

https://clang.llvm.org/docs/AttributeReference.html#noescape

> noescape placed on a function parameter of a pointer type is used to inform the compiler that the pointer cannot escape: that is, no reference to the object the pointer points to that is derived from the parameter value will survive after the function returns. **Users are responsible for making sure parameters annotated with noescape do not actually escape.** Calling free() on such a parameter does not constitute an escape.

The example file that you've posted is doing this, too:

```
// global memory, accessible by any thread from any callsite
NSMutableArray *queue;

// [MY_NOESCAPE makes a promise to the compiler
//  that the block passed to this function will not 
//  survive this function call]
NSMutableArray *queue;
void queue_block(void (^ MY_NOESCAPE block) (void)) {
    puts("queue_block");
    // [it's stored into a queue in global memory where it can be pulled out
    //  at some unknown future time; eg: the `block' ref is escaping]
    [queue addObject:block];
}
```

If emacs-macport is doing something similar, it's 100% a bug on his end.
