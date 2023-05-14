From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: native riscv64-linux: error: cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')
Date: Sun, 14 May 2023 16:32:43 +0000
Message-ID: <231537.c1546940122@nixpkgs.nixlore.dev>
In-Reply-To: <231537@nixpkgs.nixlore.dev>
References: <231537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231537#issuecomment-1546940122
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, I did find that there was like 9.0.2 built by Debian in an unofficial port, maybe we can leverage that to bootstrap? At least that might get something functional while side-stepping the GHC-cross-compile rats-nest.

Reusing other distribution's package outputs is unfortunately very painful: https://github.com/NixOS/nixpkgs/issues/193058#issuecomment-1258519949. With >= 9.6 we could ask other distributions if they'd like to publish the intermediate bindist that has to be built with hadrian, but as they don't really have an interest in that themselves, it seems like a better option to just figure it out for ourselves



> I'm a bit surprised that the situation is still seemingly so behind for GHC.

I mean you can always ask, seems like there is no request for riscv64-linux bindists on their bug tracker at the moment.
