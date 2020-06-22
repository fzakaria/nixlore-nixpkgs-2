From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang fails to build a shared library with atomics on linux
Date: Mon, 22 Jun 2020 15:40:41 +0000
Message-ID: <91285.c647604001@nixpkgs.nixlore.dev>
In-Reply-To: <91285@nixpkgs.nixlore.dev>
References: <91285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91285#issuecomment-647604001
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libatomic shouldn't be needed if your hardware has native.

As far as I know, that changed with GCC7, which came with an announcement that libatomic would be used in all cases. My own testing with GCC9 revealed that this seems not to be the case any more though, the code above does not use a call to the library, but replacing `int` with `__int128_t` makes it do so.

For clang, it  always calls into libatomic. Just build the objects instead of the `.so` and look at the output of `nm`.

> But when you do (on armv6l), 

I have amd64, so both 8 byte and 16 byte operations should be supported by the hardware.

> I'm not sure if you can just use GCC's libatomic, since the compiler is different.

The interface and abi are compatible. The code can be made to work by adding `-L/nix/store/aghiaaz22a0h4b91vx8d1z1xhz9paikf-gcc-9.3.0-lib/lib`
