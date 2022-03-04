From: "ramirez7" <ramirez7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation of freetype fails
Date: Fri, 04 Mar 2022 04:35:10 +0000
Message-ID: <160323.c1058819570@nixpkgs.nixlore.dev>
In-Reply-To: <160323@nixpkgs.nixlore.dev>
References: <160323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160323#issuecomment-1058819570
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to chime in and say your simple override fixed `freetype` for me (cross-compiling to Windows with `mingwW64`). So thanks a lot! Saved me a lot of time.

--------------

As I researched this, I found that there's really two separate issues with x-compiling `freetype`:

1. `makeWrapper` brings in `bash`. This can be solved with [`makeBinaryWrapper` - a portable, `bash`-free, drop-in replacement.](https://github.com/NixOS/nixpkgs/pull/124556) Something like `freetype = this.freetype.override { makeWrapper = makeBinaryWrapper }` worked for me.
2. `pkg-config` is for some reason using the cross-compiled one instead of the Linux (build machine) one. I found a related issue here: https://github.com/NixOS/nixpkgs/issues/49526 I'm guessing things can be done to improve `freetype`'s use of `pkg-config` when cross-compiled. But I don't exactly understand what `freetype-config` does to begin with :sweat_smile: 

I had a dependency on `freetype` due to `SDL2_ttf`, which seems to use the `freetype-config`. But despite me clobbering the `postInstall` step entirely (which mostly modified `freetype-config`), it compiled perfectly fine. No harm, no foul I guess?
