From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Fri, 15 Apr 2022 01:56:52 +0000
Message-ID: <168213.c1099780754@nixpkgs.nixlore.dev>
In-Reply-To: <168213@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1099780754
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann, I have been getting occasional segfaults from the binaries that ghc-8.6.5 produces on powerpc64el-linux.  For example:

```
[749637.456652] ghc:w[17623]: segfault (11) at 4201e58c9000 nip 7ffff2001d74 lr 7fffea03ee68 code 1
[749637.456655] ghc:w[17637]: segfault (11) at 4201e58c9000 nip 7ffff2001d74 lr 7fffea009614 code 1
[749637.456659]  in libHSghc-8.6.5-ghc8.6.5.so[7fffee5e0000+7250000]
[749637.456663]  in libHSghc-8.6.5-ghc8.6.5.so[7fffee5e0000+7250000]
[749637.456665] ghc:w[17623]: code:
[749637.456666] ghc:w[17637]: code:
[749637.456667] 384242c0 3bf6ffc8
[749637.456669] 384242c0
[749637.456670] 7c3fc040 41c0004c
[749637.456671] 3bf6ffc8
[749637.456672] 3fe2fef0 3bff61d8
[749637.456673] 7c3fc040
[749637.456674] fbf6fff0 7dee7b78
[749637.456676] 41c0004c
```

They seem to happen most frequently in the `Setup` binary that ghc tends to compile as part of building a package.  So far I can always get things to continue by simply retrying the build.

I've put this machine through a whole lot of stressful compilation over the last week, and have not encountered any unexpected segfaults from anything other than ghc and/or ghc-compiled code, so I don't think the machine is at fault.  I will have a second Raptor Talos II online in the next few days.

It appears that with the patch above, nix treats ghc-8.6.5 as the "preferred haskell compiler" for powerpc64el.  Is there some way I can tell nixpkgs that it ought to be using something newer?  For example,

```
nix-build . -A haskellPackages.happy
```

... will use the bootstrapping binary to build happy, rather than using a nix-built ghc (which I would imagine is always preferable, no?)

I'm a bit confused about why this is happening, because as far as I can tell `ghc865Binary` is not used for anything except the `bootPkgs` of other ghc derivations.  But it's a bit hard to untangle the control flow of `haskell-packages.nix`...
