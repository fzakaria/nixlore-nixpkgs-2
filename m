From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server missing wrapping scripts checking ABI compatibility
Date: Fri, 03 Jun 2022 04:37:53 +0000
Message-ID: <175565.c1145577248@nixpkgs.nixlore.dev>
In-Reply-To: <175565@nixpkgs.nixlore.dev>
References: <175565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175565#issuecomment-1145577248
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn Those are good questions, but I don't really have any good answers for you.  Let me try to explain what I do know.

My company recently updated our code-base to LTS-19 / GHC-9.0.2.  One of the problems a few people ran into is that apparently the HLS-1.7.0.0 bindist built with GHC-9.0.2 and installed by ghcup is not "compatible" with the GHC-9.0.2 bindist that `stack` uses.  Aside from the above issues on the HLS issue tracker, the only place this appears to currently be documented is:

https://github.com/haskell/vscode-haskell/tree/1a7cfed578e94780cd61f59a49dda5f7cea136bd#ghc-abis-dont-match

The work-around that people are using is to use `ghcup` to compile HLS locally, instead of just using the HLS bindist:

```console
$ cabal update
$ ghcup compile hls --jobs $(nproc) --git-ref master --ghc 9.0.2
```

Although, I'm not sure why this works, since `ghcup` should still be using a ghc bindist to do this compilation of HLS, and that ghc bindist should still be incompatible with the ghc-9.0.2 bindist used by stack for LTS-19.

(We're not actually using HLS from Nixpkgs at work, but I did think that this abi-hash checker script thing could be useful for the HLS in Nixpkgs, which is why I opened this issue.)

---------------------------------------

> Do you know if this would catch mismatches between the glibc versions that hls and ghc are linked against?

My hope is that it would, although I don't know for sure.

The wrapper script introduced by HLS basically checks the abi hashes of the boot packages of the GHC it was compiled with, and compares them to the abi hashes of the boot packages of the GHC you're trying to use in your project.  I think the following line gets replaced at HLS build-time with the abi hashes of the boot packages of GHC that HLS was built with:

https://github.com/haskell/haskell-language-server/blob/6742c205c8386a2898d3a8baa830ecc75713845d/bindist/wrapper.in#L6

And then the actual calculation of your own local GHC boot package abis, along with the comparison to the HLS GHC boot package abis happens here:

https://github.com/haskell/haskell-language-server/blob/6742c205c8386a2898d3a8baa830ecc75713845d/bindist/wrapper.in#L77

As to whether or not this would catch mismatches between the glibc versions that hls and ghc are linked against, I'm not sure.  It depends on whether the system libraries that GHC is linked to are used in the calculation of the abi hash.  I'm not sure exactly what goes into the calculation of the abi hash.  Maybe someone like @sternenseemann knows this?

It would be unfortunate if the above abi-hash checks don't catch things like different glibc versions.  But, even if they don't, the abi-hash checks will still likely catch things like:

- Using the same version of GHC, but compiled with different options (like profiling vs. no profiling)
- Using the same version of GHC, but where one GHC is `haskell.compiler.ghc902` and the other GHC is `haskell.compiler.native-bignum.ghc902`.  (This can happen if a user accidentally installs HLS globally, but then tries to use `pkgsStatic.haskellPackages` in one of their projects.)

> Although I wonder a bit what "this was introduced" means. Because it apparently is not part of the hackage distribution?

I'm also not sure about this.  I know that if you install HLS with `ghcup` you get the wrapper script.  But I'm not sure if `ghcup` is doing something special here or what.  I imagine we could open an issue on the HLS repo asking for this script to be included in the hackage sdist if it is not already.
