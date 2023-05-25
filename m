From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flyctl hangs on startup when run under github-runner
Date: Thu, 25 May 2023 20:38:57 +0000
Message-ID: <233821.c1563480145@nixpkgs.nixlore.dev>
In-Reply-To: <233821@nixpkgs.nixlore.dev>
References: <233821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233821#issuecomment-1563480145
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OMG so now I've got this reproduced quite a bit and it's a bit more insidious, even. To trigger this, you need to:

* Run under the github-runner (still TODO how to reduce that)
* Run a cgo-built dynamically linked go program (doesn't matter if it's 1.20 or 1.19) *with the unstable toolchain* - a cgo-built dynamically linked go program from the `nixpkgs-22.11` branch works correctly!

I added a test program to the repro repo, under https://github.com/antifuchs/nixpkgs-bug-repro-flyctl/tree/main/testapp - when I run the `testapp-cgo` attribute ([built to ensure cgo builds a dynamically-linked binary](https://github.com/antifuchs/nixpkgs-bug-repro-flyctl/blob/ff82dc3a520041bd954cb9d9e98e66238696b480/flake.nix#L29-L61)), it hangs exactly like flyctl does (which also is a cgo-built dynamically linked binary).

That binary correctly runs under the github-runner when built with `pkgs-stable.buildGoModule` (or `buildGo119Module`); it fails to start up within 1 minute built with `pkgs-unstable.buildGo*Module`.

So that's great(ℹ️) news, I'll work on getting github-runner out of the way of figuring this out now.
