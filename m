From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ucx: enableCuda in an overlay causes infinite recursion
Date: Mon, 26 Jun 2023 21:15:21 +0000
Message-ID: <239182.c1608274778@nixpkgs.nixlore.dev>
In-Reply-To: <239182@nixpkgs.nixlore.dev>
References: <239182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239182#issuecomment-1608274778
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it seems that the original issue does not belong in nixpkgs, but I don't know how to move issues between repos.
What is a nixpkgs issue, is that `(import <nixpkgs> { overlays = [ (final: prev: { ucx = prev.ucx.cudaSupport = true; }) ]; }).ucx` is an infinite recursion, because of:

https://github.com/NixOS/nixpkgs/blob/d409d42ce7d2f863dddbf19c12c6ccc989a637d6/pkgs/development/compilers/cudatoolkit/common.nix#L127-L131

This is exactly what happens at
https://github.com/SomeoneSerge/nixpkgs-cuda-ci/blob/8b461ff67bae99323d1b8913f89f387aa92bc020/nix/overlays.nix#L32-L34
