From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Wed, 13 Sep 2023 08:18:00 +0000
Message-ID: <252348.c1717162434@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1717162434
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is actually breaking before the init is even executed in the initialization of the kernel. Maybe when loading the bcachefs kernel module?
> 
> That could be it, but I'm unsure as to why some tests work and others don't. Was there any new nix-specific patches to the base kernel in nixpkgs?

It seems to be mainly an issue when it's used as a root filesystem and this code path is active: https://github.com/NixOS/nixpkgs/blob/37123711fc87a829ee78f3bac80799b8fd10e3f2/nixos/modules/tasks/filesystems/bcachefs.nix#L66

Maybe the bug gets triggered if the bcachefs module is loaded early? The patches in NixOS are relatively boring: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/patches.nix
