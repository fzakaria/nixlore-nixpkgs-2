From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: build from source
Date: Thu, 09 Jun 2022 10:01:26 +0000
Message-ID: <176998.c1150925134@nixpkgs.nixlore.dev>
In-Reply-To: <176998@nixpkgs.nixlore.dev>
References: <176998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176998#issuecomment-1150925134
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann 

> I’m a bit sceptical. haskell.packages.ghc8107.purescript was fixed by me last week and all it took me was about an hour, so I’m not sure all this manually orchestrated stuff is necessary.

The big problem is that PureScript sometimes has very specific version bounds that have to do with correctness.  So sometimes you can get PureScript building with a different set of package versions than upstream supports, but the resulting binaries end up having bugs at runtime.

@a-m-joseph's explanation touched on this:

> I don't think any other approach is going to yield a long-term robust built-from-source purescript, based on [comments from the purescript developers](https://github.com/purescript/purescript/blob/e4c98bb3e1829862ba0c9c0cec5e82c360ce4d9d/purescript.cabal#L98):
>
> >  NOTE: Please do not edit these version constraints manually. They are   deliberately made narrow because changing the dependency versions in   use can often result in changes in the compiler's behaviour.  The   PureScript compiler is an executable first and foremost, and only incidentally a library, and supporting a wide range of dependencies is   not a goal.

It would be safest for us if we distributed PureScript either as a patchelf'd binary, or compiled from source with the exact same set of transitive dependencies as upstream.  In the past I've gotten `haskellPackages.purescript` compiling without fully matching the blessed upstream dependency versions, but there is always a little risk in this.  I've never considered making `haskellPackages.purescript` this the actual top-level `purescript` attribute.

We also don't have any guarantee that PureScript will continue tracking relatively closely to the LTS we're on.
