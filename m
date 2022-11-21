From: "aameen-tulip" <aameen-tulip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Mon, 21 Nov 2022 15:39:58 +0000
Message-ID: <200718.c1322253628@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1322253628
X-GitHub-Login: aameen-tulip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One example of boilerplate is this example. Here I have wrappers around any `import` and `read*` routines to allow emulating `pure` and `no IFD` modes even if Nix is running with `--impure`.

```
  coerceJSON' = { pure ? lib.inPureEvalMode, ifd ? true }: x: let
    isPjs = ( builtins.isAttrs x ) &&
            ( ! ( ( x ? outPath ) || ( x ? __toString ) ) );
    p'   = lib.coercePath x;
    pjs  = lib.importJSON p;
    msgD = "coercePjs: Cannot read path '${p'}' when `ifd' is disable.";
    forD = if ifd then pjs else throw msgD;
    msgP = "coercePjs: Cannot read unlocked path '${p'}' in pure mode.";
    forP = if ( ! pure ) || ( lib.isStorePath p' ) then pjs else throw msgP;
  in if isPjs then x else
     if ( lib.isDerivation x ) then forD else forP;
```

Nothing too special, but this would be tedious to write in multiple routines, so often times I was wrapping things in a path construct.

Again though, probably not useful in Nixpkgs, just wanted to provide an example of what I was talking about.
