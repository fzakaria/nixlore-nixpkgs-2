From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lazy evaluation of types of `listOf oneOf` causes option missing errors when inner types are submodules
Date: Tue, 01 Mar 2022 00:28:17 +0000
Message-ID: <158503.c1054848634@nixpkgs.nixlore.dev>
In-Reply-To: <158503@nixpkgs.nixlore.dev>
References: <158503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158503#issuecomment-1054848634
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should close this as wont-fix, because indeed as @GrafBlutwurst already discovered, `either`/`oneOf` relies on types `.check` function to make decisions, which doesn't work great because `.check` in the current module system is really only a very basic and shallow check meant mainly for triggering early "A definition of option <option> is not of type <type>" errors. Complete type checking is only done with a types `.merge` function. That's a shortcoming of how the current module types work, how full checking and merging are tightly interleaved.

However, while the module system could use some redesign, and `either`/`oneOf` doesn't work great, I believe there's nothing stopping us from having proper [ADT](https://en.wikipedia.org/wiki/Algebraic_data_type)'s similar to @GrafBlutwurst's [proof-of-concept](https://gist.github.com/GrafBlutwurst/2d6156321d6b89cb21a1d0702f5d853e). Previous work is https://github.com/shlevy/nix-adt by @shlevy, but I believe for proper module system integration it needs a bunch of work.

I think to close this issue we should at least document the current limitations of `either`/`oneOf`.
