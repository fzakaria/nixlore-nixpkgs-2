From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: build fat library for x86_64, arm64, arm64e on darwin
Date: Tue, 04 Jan 2022 08:19:30 +0000
Message-ID: <153441.c1004606692@nixpkgs.nixlore.dev>
In-Reply-To: <153441@nixpkgs.nixlore.dev>
References: <153441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153441#issuecomment-1004606692
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `libredirect` currently fails to build on macOS machines
> 
> What do you mean by that? It builds on Hydra: https://hydra.nixos.org/job/nixpkgs/staging-next/libredirect.x86_64-darwin

that is `x86_64-darwin`. And the `aarch64-darwin` probably just builds by coincidence that the hydra builder use rather old BigSur versions? It appears somewhere during the BigSur updates a new `dyld` was introduced that didn't like the `aarch64` (`arm64` in apple speak), anymore and as such `libredirect` started failing to build on those machines.
