From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to craft an environment with overridden glibc
Date: Thu, 08 Jul 2021 03:09:11 +0000
Message-ID: <129595.c876087007@nixpkgs.nixlore.dev>
In-Reply-To: <129595@nixpkgs.nixlore.dev>
References: <129595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129595#issuecomment-876087007
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following ugly expression should give you a gcc wrapper that uses your custom libc, but doesn't require rebuilding the compiler with said libc:

```nix
let
  pkgs = import ./. {};

  yourLibc = with import ./../nixpkgs-old {}; glibc;
in pkgs.wrapCCWith {
  cc = pkgs.gcc-unwrapped;

  libc = yourLibc;
  bintools = pkgs.binutils.override {
    libc = yourLibc;
  };
}
```

Edit: Made it more obvious where to override the glibc
