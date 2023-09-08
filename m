From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: no split-output overrides
Date: Fri, 08 Sep 2023 04:11:29 +0000
Message-ID: <253867.c1711047997@nixpkgs.nixlore.dev>
In-Reply-To: <253867@nixpkgs.nixlore.dev>
References: <253867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253867#issuecomment-1711047997
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was mistaken -- Nix is smart enough to know not to force dependencies where there are none: the dependencies are only present on the `lib` output.

I conflated seeing the full `libcublas` closure with all outputs in the PyTorch closure with this. In reality, it was because `libcublas` was being included by CUDNN (which is closed in https://github.com/NixOS/nixpkgs/pull/253951).
