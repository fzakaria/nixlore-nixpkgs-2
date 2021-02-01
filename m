From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda packages are incompatible with -Werror
Date: Mon, 01 Feb 2021 10:19:09 +0000
Message-ID: <111460.c770744803@nixpkgs.nixlore.dev>
In-Reply-To: <111460@nixpkgs.nixlore.dev>
References: <111460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111460#issuecomment-770744803
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Actually if you rebuild a Haskell package with cabal with different compiler flags, it will rebuild the package. That's sort of the same what's happening here, isn't it?
> 
> Does this propagate into packages though?

I'm a bit hazy on the details, but if you do e.g. `-fno-code` or also profiling flags I believe all the dependencies will be rebuilt with the new flags. With other flags like `-O` I think not, though.

> The problem here is that if I have a file not in the package that depends on the package and I try to compile my file with -Werror, then the Werror propagates to the package and causes a rebuild of the package

Yes. One should write a `shell.nix` that contains an `agdaWithPackages` where one can also specify all options like `-Werror`. Then that shell should give you the package built with `-Werror`, and also a wrapped agda with `-Werror` specified by default.
