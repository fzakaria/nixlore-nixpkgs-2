From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add alderlake support
Date: Sat, 24 Jun 2023 12:28:34 +0000
Message-ID: <237167.c1605446810@nixpkgs.nixlore.dev>
In-Reply-To: <237167@nixpkgs.nixlore.dev>
References: <237167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237167#issuecomment-1605446810
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to add support for `rocketlake` and `graniterapids` but find something really puzzled me.

In the current version of nixpkgs, `znver1` was listed as an inferior over `skylake`. However there exist instructions supported by `skylake` but not supported by `znver1` (such as `SAHF`). I wonder if there is something important I do not realize, maybe `SAHF` was renamed into some other name in AMD CPUs, or it was never used in practice (like something in [x32](https://en.wikipedia.org/wiki/X32_ABI) stuff).

Another confusion is [here](https://github.com/NixOS/nixpkgs/blob/42637bd82223ba0e8c21e8ce5ec6b905b2967593/lib/systems/architectures.nix#L57), the expression before `++` seems no effect as `cannonlake` has already been an inferior over `skylake-avx512`. This may be also a typo mistake?

By the way, I find the `inferiors` attribute set was only used by nix-daemon and only used once ([here](https://github.com/NixOS/nixpkgs/blob/42637bd82223ba0e8c21e8ce5ec6b905b2967593/nixos/modules/services/misc/nix-daemon.nix#L832)).

So I think the corresponding code would be better to be refactored. It might better to just write cpu architectures and their supported instructions into nix, as well as some information about instuctions (such as some of them may never be used in practice), and let nix automatically decide which cpu type is inferior over another. But this may take a lot of time to do and really need an expertise to review the code. Let me make a pr when I have more spare time.
