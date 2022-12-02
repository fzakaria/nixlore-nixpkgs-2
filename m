From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: wrap with ld-wrapper
Date: Fri, 02 Dec 2022 21:34:51 +0000
Message-ID: <172452.c1335864863@nixpkgs.nixlore.dev>
In-Reply-To: <172452@nixpkgs.nixlore.dev>
References: <172452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172452#issuecomment-1335864863
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius I've poked at using wrapBintools for this for a proof of concept for work. One big issue with it is that it's less than helpful on macOS without some patching. Further, it's hard to test since changing the original file will be a world rebuild. We should possibly introduce a new parameter to it or use a postInstall hook or something to work around this issue.

```nix
{ mold
, stdenv
, libcCross
, callPackage
, darwin
}:
let wrapBintoolsWith2 =
  { bintools
  , libc ? if stdenv.targetPlatform != stdenv.hostPlatform then libcCross else stdenv.cc.libc
  , ...
  } @ extraArgs:
  callPackage ./pkgs/build-support/bintools-wrapper2 (
    let self = {
      nativeTools = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false;
      nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
      nativePrefix = stdenv.cc.nativePrefix or "";

      noLibc = (self.libc == null);

      inherit bintools libc;
      inherit (darwin) postLinkSignHook signingUtils;
    } // extraArgs; in self
  );
in
wrapBintoolsWith2 {
  bintools = mold;
}
```

I've patched binutils-wrapper2/default.nix like so:

```
      # added ld.mold ld64.mold
      for variant in ld.gold ld.bfd ld.lld ld.mold ld64.mold; do
        local underlying=$ldPath/${targetPrefix}$variant
        [[ -e "$underlying" ]] || continue
        wrap ${targetPrefix}$variant ${./ld-wrapper.sh} $underlying
      done
```
