From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `kernelTarget` attr is ignored in `buildKernel` (linux)
Date: Thu, 25 May 2023 22:36:41 +0000
Message-ID: <234084.c1563594252@nixpkgs.nixlore.dev>
In-Reply-To: <234084@nixpkgs.nixlore.dev>
References: <234084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234084#issuecomment-1563594252
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Use `buildKernel` with an override of the `kernelTarget` via `overrideAttrs`

There's no such attribute in the kernel derivation.  The only mention of
kernelTarget in Nixpkgs is an attribute of the *kernel config file*.  It
deosn't seem to do anything and can probably be removed.

If you want to build a kernel with a custom target, that's a property of
the platform being built for, so you should set linux-kernel.target in
localSystem or crossSystem appropriately when you import Nixpkgs.
