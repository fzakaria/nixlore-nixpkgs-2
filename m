From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnvidia-container-1.0.6.drv fails to build: missing rpcgen
Date: Sun, 25 Oct 2020 13:31:35 +0000
Message-ID: <101517.c716148795@nixpkgs.nixlore.dev>
In-Reply-To: <101517@nixpkgs.nixlore.dev>
References: <101517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101517#issuecomment-716148795
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is related to #95089. I tried using the recommended approach of settings `NIX_CFLAGS_COMPILE` + `NIX_LDFLAGS` but that doesn't work because no matter what `libnvidia-container` wants to build and install every target. Even with a patch, it's not clear if `nvidia-docker` needs all of the build outputs of `libnvidia-container` or just the shared libraries.

> Looks like `nvidia-docker` definitely needs the `nvidia-container-cli` binary :(

As I understand it, you investigated whether it was possible to skip the phase that required rpcgen or not, correct ?
Thanks for doing that 👍 

> Ok, I was able to get a successful build of `nvidia-docker` by using a sort-of-gross patch to the `libnvidia-container` top-level `Makefile`.

Could you please share your finding ? It could help either propose a fix or find the root cause.
