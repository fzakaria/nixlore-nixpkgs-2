From: "leonschoorl" <leonschoorl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghdl-llvm is missing zlib at runtime
Date: Mon, 19 Feb 2024 16:21:56 +0000
Message-ID: <113401.c1952809203@nixpkgs.nixlore.dev>
In-Reply-To: <113401@nixpkgs.nixlore.dev>
References: <113401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113401#issuecomment-1952809203
X-GitHub-Login: leonschoorl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The meaningful difference is these two environment variables:
```
declare -x NIX_CC_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu="1"
declare -x NIX_LDFLAGS="-L/nix/store/ykh8zgm27qqhfxcq77jlap5ahrplrk54-zlib-1.3/lib"
```
When I manually set those then ghdl works outside of nix-shell too.

From what I understand of it, ghdl calls out to "gcc" to link the resulting binary.
But gcc is actually a wrapper `/nix/store/i6zjqpawh725z1lyg3alglzlabnzbjx7-gcc-wrapper-12.3.0/bin/gcc`.
And that wrapper responds to the combination of those two environment vars to pass that `-L` option to the real gcc so it'll find `libz.so.1` in that directory.
