From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnvidia-container-1.0.6.drv fails to build: missing rpcgen
Date: Sun, 25 Oct 2020 15:57:37 +0000
Message-ID: <101517.c716170121@nixpkgs.nixlore.dev>
In-Reply-To: <101517@nixpkgs.nixlore.dev>
References: <101517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101517#issuecomment-716170121
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GuillaumeDesforges Yeah, I was looking into whether I could build `nvidia-docker` using `libtirpc` as per the recommendation in #95089. You still need the `rpcgen` phase I believe, but as you found adding `rpcsvc-proto` is sufficient to get past that part of the build.

What I found was not very encouraging:

First, I tried depending on `libtirpc`. This doesn't work because the `Makefile` that ships with `libnvidia-container` will build the `shared`, `static`, and `tools` targets. `static` is problematic because the `libtirpc` package doesn't contain static libraries (it's also a different version [1.1.4] than what nixpkgs contains, though I don't know if that's problematic).

I tried patching the `Makefile` enough to get only the `shared` and `tools` targets to build, and then realized that I needed to set the `-DWITH_TIRPC` define compiler flag.

This seems to work, though the patch is quite a hack. I can put up a PR for this if you'd like.

I tried another approach to avoid patching but it didn't work out and that was to vendor in the right version of libtirpc (using `fetchurl`). That doesn't seem to work because for whatever reason the compiler cannot find the `libtirpc` includes even though they exist in a location that AFAICT was consistent with how the Makefile operates. This of course probably wasn't actually true but by this point I was pretty annoyed and didn't feel like digging any further.
