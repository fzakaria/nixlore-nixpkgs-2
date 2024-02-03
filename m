From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sat, 03 Feb 2024 12:07:22 +0000
Message-ID: <248547.c1925303931@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1925303931
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge

> Oh forgot to follow-up: this builds up to `cudaPackages.saxpy` just fine on x86_64-linux, but building for aarch64-linux (in qemu) fails early on with https://gist.github.com/SomeoneSerge/dbe6a289cb1d1ebf3c5db31f0d3a4be3

I read the sources of these tests and they just overflow the stack in different ways. There's nothing about the dynamic linker there at all.

I suppose it is theoretically possible this code somehow breaks those tests, but I fail to see how it could.

Are you sure your arm build does not fail without this PR applied when building without the hydra cache?
