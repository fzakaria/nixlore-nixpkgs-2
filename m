From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Wed, 30 Aug 2023 14:48:26 +0000
Message-ID: <127902.c1699329184@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1699329184
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, the generation of NSConcreteGlobalBlock in stack literals is intentional and depends on `__attribute__((noescape))`.

Sorry, I worded this poorly. What I meant was that in this context, `NSConcreteGlobalBlock` is generated as a direct result of the annotation. `clang` definitely also does some escape analysis to determine if un-annotated blocks can be global.

I want to clarify that I find both approaches (respecting `__attribute__((noescape))` or not in this scenario) reasonable. When I say that Apple `clang` diverges, I just mean that it behaves differently, and I'm not saying that its behavior is worse.

> I don't think that's totally right -- `__attribute__((noescape))` is just a way for the programmer to say "trust me" to the compiler, to force the compiler to optimize as if it's a temporary. But there are also noescape blocks that aren't explicitly labeled as such, as far as I understand it.

That is how I understand it as well :)

> If emacs-macport is doing something similar, it's 100% a bug on his end.

`emacs-mac` does indeed label the block parameters of the queuing functions as `CF_NOESCAPE`, just like my reproducer. The intent here may have been to avoid unnecessary allocations that come with copying the blocks to the queue, which would require either thread's execution to stop until the other is done executing. Of course, that doesn't happen in practice, as evidenced by my last patch. I think it's possible that, at some revision of `emacs-mac` in the past, both threads were synchronized perfectly and were able to refer to stack blocks from the other thread without any issues.

Anyway, the system `clang` does not generate stack local blocks with `isa = NSConcreteGlobalBlock`, so the optimization there clearly isn't working correctly if it was meant as such.
