From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcHEAD: Mark "exceptions" as a core library
Date: Wed, 19 Aug 2020 09:50:39 +0000
Message-ID: <95788.c676054957@nixpkgs.nixlore.dev>
In-Reply-To: <95788@nixpkgs.nixlore.dev>
References: <95788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95788#issuecomment-676054957
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to add this to the `configuration-ghc8.10.nix` file as well?

It looks like it is already the case, it was added by: 2514bddbf77b63c971b258562ead454af1ace4eb . Probably we simply forgot updating `ghcHEAD`, as you said it's not as widely used.

> @utdemir Do you know of some library that I can try compiling that uses exceptions and compiles correctly with ghcHEAD?

Not easily. I had the issue when compiling `doctest`'s tests, where I hit this case: https://github.com/NixOS/nixpkgs/blob/22c2b8d7b4b7b5c53e7d4cdecd019458654c93b6/pkgs/development/haskell-modules/generic-builder.nix#L425-L427

Unfortunately, it requires hundreds of lines of overrides to get `doctest` dependencies compile, even after that tests fail for a different reason after applying this patch. As an alternative, I tried `safe-exceptions` which is pretty dependency-light, however it did compile successfully both with and without this patch. That confuses me, I don't know why is it complaining on `doctest` but not on `safe-exceptions`. I'll try to get a small reproducing example tomorrow.
