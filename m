From: "zopsicle" <zopsicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang and bindgen wrapper scripts override user-supplied target, inhibiting cross compilation.
Date: Sun, 20 Nov 2022 11:42:56 +0000
Message-ID: <201939.c1321109943@nixpkgs.nixlore.dev>
In-Reply-To: <201939@nixpkgs.nixlore.dev>
References: <201939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201939#issuecomment-1321109943
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation, that makes more sense!

I'd like to have one shell with both native and multiple cross platform toolchains, so that's unfortunate. It works with GCC, as cross compiling GCCs don't have conflicting executable names. But that doesn't seem to be the case for bindgen.

However! I found that the wrapper script ends with passing the values in `NIX_CFLAGS_COMPILE` as the final arguments to bindgen, so I can just invoke `NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -target $target" bindgen ...` and it works! 😁 (This is probably not the intended purpose of said variable, but it works.)
