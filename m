From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: disable stripping once again on ARMv8
Date: Sun, 20 Sep 2020 01:30:01 +0000
Message-ID: <98265.c695445239@nixpkgs.nixlore.dev>
In-Reply-To: <98265@nixpkgs.nixlore.dev>
References: <98265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98265#issuecomment-695445239
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delroth 

> Hmm, I'm confused as to why there's a diff on Darwin and why ofborg seems to be trying to rebuild some x86_64 targets. I was expecting this to only cause rebuilds on ARMv8.

I think this is causing rebuilds because it defines `dontStrip` in the builder environment even when not on ARM:

```console
$ git checkout PARENT_COMMIT_OF_THIS_PR # the parent commit of ab85f1b 
$ nix-instantiate -A haskell.compiler.ghc865Binary
/nix/store/pz3g8s49cz7y7pq1lw04ssgl9f01fk5p-ghc-8.6.5-binary.drv
$ git checkout ab85f1b # the commit from this PR
$ nix-instantiate -A haskell.compiler.ghc865Binary
/nix/store/h3hbi22nns76xszisi5hwg5j087m4z1r-ghc-8.6.5-binary.drv
$ nix-diff /nix/store/pz3g8s49cz7y7pq1lw04ssgl9f01fk5p-ghc-8.6.5-binary.drv /nix/store/h3hbi22nns76xszisi5hwg5j087m4z1r-ghc-8.6.5-binary.drv
- /nix/store/pz3g8s49cz7y7pq1lw04ssgl9f01fk5p-ghc-8.6.5-binary.drv:{out}
+ /nix/store/h3hbi22nns76xszisi5hwg5j087m4z1r-ghc-8.6.5-binary.drv:{out}
• The environments do not match:
    + dontStrip=
```

The above is on Linux x86_64.  You can see that `dontStrip=` exists in the environment now, even though it is empty.

In the future, if you wanted to do this without causing a mass rebuild, most people optionally append the attribute:

```nix
stdenv.mkDerivation ({
  ...
} // lib.optional stdenv.hostPlatform.isAarch64 {
  dontStrip = true;
})
```

This avoids the mass rebuild on platforms other than aarch64.

----------------------------------------------------------------

However, in the Haskell case, we normally send all PRs to the `haskell-updates` branch, and just let the mass rebuild take place.

So can you change the base branch for this PR to `haskell-updates`?
