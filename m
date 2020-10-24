From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnvidia-container-1.0.6.drv fails to build: missing rpcgen
Date: Sat, 24 Oct 2020 15:33:23 +0000
Message-ID: <101517.c715939618@nixpkgs.nixlore.dev>
In-Reply-To: <101517@nixpkgs.nixlore.dev>
References: <101517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101517#issuecomment-715939618
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is related to https://github.com/NixOS/nixpkgs/pull/95089. I tried using the recommended approach of settings `NIX_CFLAGS_COMPILE` + `NIX_LDFLAGS` but that doesn't work because no matter what `libnvidia-container` wants to build and install every target. Even with a patch, it's not clear if `nvidia-docker` needs all of the build outputs of `libnvidia-container` or just the shared libraries.
