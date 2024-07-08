From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `kernelTarget` attr is ignored in `buildKernel` (linux)
Date: Mon, 08 Jul 2024 17:52:47 +0000
Message-ID: <234084.c2214826831@nixpkgs.nixlore.dev>
In-Reply-To: <234084@nixpkgs.nixlore.dev>
References: <234084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234084#issuecomment-2214826831
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this 

> 1. Use `buildKernel` with an override of the `kernelTarget` via `overrideAttrs`
> There's no such attribute in the kernel derivation. The only mention of kernelTarget in Nixpkgs is an attribute of the *kernel config file*. It deosn't seem to do anything and can probably be removed. If you want to build a kernel with a custom target, that's a property of the platform being built for, so you should set linux-kernel.target in localSystem or crossSystem appropriately when you import Nixpkgs.

I wish I knew this earlier. Been fucking around with the buildKernel drvs wondering where it sources that stuff from. I didn't
know these variables existed and if I wouldn't have found out I probably would have give up porting nixos to s390X (e.g Z10 mainframes as I happen to have one of these for a while)
