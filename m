From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Sun, 22 May 2022 22:12:06 +0000
Message-ID: <172749.c1133997561@nixpkgs.nixlore.dev>
In-Reply-To: <172749@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#issuecomment-1133997561
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see what's happening now: stripping binaries invalidates the signature (see https://github.com/NixOS/nixpkgs/pull/105026#discussion_r568593017). This is supposed to be avoided by having a [wrapped version of `strip`](https://github.com/NixOS/nixpkgs/blob/130bff590ed8266c39a44e3944fd30e28897a8b3/pkgs/build-support/bintools-wrapper/default.nix#L373-L389) that recreates the signature, but that wrapped version lives in `cc`, and `cctools` contains the non-wrapped version.

Indeed, in a [previous build](https://hydra.nixos.org/build/176001406/log) of `coq` we can see this:

```
strip is /nix/store/qlicbgwj6mddbcdcfsqqp7g5fq3rphd1-clang-wrapper-11.1.0/bin/strip
```

whereas in the [current build](https://hydra.nixos.org/build/177590768/nixlog/2), it's

```
strip is /nix/store/bi8ya5scc3305x4wa4nay5gmvriq4pxv-cctools-port-949.0.1/bin/strip
```

I am now convinced that https://github.com/NixOS/nixpkgs/pull/174038 fixes this.
