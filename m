From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.gnu64.stdenv` fails to build on `x86_64-linux`
Date: Thu, 13 Jul 2023 04:01:48 +0000
Message-ID: <243176.c1633511437@nixpkgs.nixlore.dev>
In-Reply-To: <243176@nixpkgs.nixlore.dev>
References: <243176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243176#issuecomment-1633511437
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:warning: **Note: this wasn't working even before #238154.** :warning:

Nixpkgs `gcc` expression has a lot of problems, and has always had a lot of problems, when `hostPlatform.config == buildPlatform.config` but `hostPlatform != buildPlatform`.

`gcc` is designed to `make install` differently when the two `config` values are equal, because it's designed for **an FHS universe where there is only one `/usr`.**  So it has to be careful not to overwrite the `hostPlatform` libraries when it installs the `buildPlatform` libraries.

Nixpkgs doesn't have this problem, and we generally want stuff in `$lib`, not `$lib/${targetConfig}/lib`.  But it's a game of whack-a-mole with `gcc`'s `Makefiles` because **"what upstream wants" is and always will be "what most distros do" -- which isn't what we do.**

Please be patient.

Right now, touching *anything* in `builder.sh` causes a full `stdenv` rebuild, meaning a weeks-long PR cycle through `staging`.  This friction is why our `gcc` expression is in such a sorry state of disrepair.  Nobody wants to work on it when it's so fragile and cumbersome.

#237856 will take us a long way towards making it easier to fix these kinds of bugs, without a `stdenv` rebuild, and without having to go through `staging`.  Please be patient and wait a bit, so I can fix this problem the easy way once that's done, instead of having to fix it the really really hard and painful way right this instant.

If you're in urgent need of a fix, try disabling link-time optimization (`enableLTO=false`).
