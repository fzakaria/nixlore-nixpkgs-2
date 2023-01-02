From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs has broken
Date: Mon, 02 Jan 2023 23:10:14 +0000
Message-ID: <208812.c1369263148@nixpkgs.nixlore.dev>
In-Reply-To: <208812@nixpkgs.nixlore.dev>
References: <208812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208812#issuecomment-1369263148
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I don't exactly know how to fix it, but I can add what I do know

The error is coming from `ghcjs` compiling the `base` package, specifically this line of the `System.Posix.Internal` module which provides a `ghcjs` shim for the `st_mtime` function

https://github.com/ghc/ghc/blob/a5bd0eb8dd1d03c54e1b0b476ebbc4cc886d6f19/libraries/base/System/Posix/Internals.hs#L557

```haskell
foreign import javascript unsafe "(($1_1,$1_2) => { return h$base_st_mtime($1_1,$1_2); })"    st_mtime :: Ptr CStat -> IO CTime
```

… and the error message is coming from here:

https://github.com/ghcjs/ghcjs/blob/ghc-8.10/src/Gen2/Generator.hs#L2197

I suspect that it might be related to `/nix/store/1gdmj35whkam4bp7s1ck1f06sp020f9z-base-CTime-64-bit-with-ghcjs.patch` in the logs, but I can't seem to find where that patch is coming from or what its contents are
