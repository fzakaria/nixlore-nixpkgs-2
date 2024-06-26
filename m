From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mingw cross-compiler is broken when invoked outside of nix
Date: Wed, 26 Jun 2024 13:01:06 +0000
Message-ID: <144126.c2191636215@nixpkgs.nixlore.dev>
In-Reply-To: <144126@nixpkgs.nixlore.dev>
References: <144126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144126#issuecomment-2191636215
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might want to try `win32` or `single` threading model instead to avoid extra library dependency.

For anyone who, like I was, is not sure how to do this, I found the following snippet in `dxvk`'s derivation:

```nix
  let
    useWin32ThreadModel =
      stdenv:
      overrideCC stdenv (
        stdenv.cc.override (old: {
          cc = old.cc.override {
            threadsCross = {
              model = "win32";
              package = null;
            };
          };
        })
      );
```
