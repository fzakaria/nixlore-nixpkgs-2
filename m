From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_2.nvidia_x11: disable ibt
Date: Sat, 25 Feb 2023 23:38:48 +0000
Message-ID: <217718.c1445227836@nixpkgs.nixlore.dev>
In-Reply-To: <217718@nixpkgs.nixlore.dev>
References: <217718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217718#issuecomment-1445227836
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit confused. So after I disabled ibt I still got this message when executing "nixos-rebuild switch". `error: Package ‘nvidia-x11-525.89.02-6.2’ in /nix/store/yazy3m5kyqabfsqzdiiv5il98y99p0f5-nixos/nixos/pkgs/os-specific/linux/nvidia-x11/generic.nix:125 is marked as broken, refusing to evaluate.`
> 
> I can still rebuild when using `NIXPKGS_ALLOW_BROKEN=1` but is there another solution currently?

If you want to use this patch before it reaches unstable, I'd suggest you to keep a fork of nixpkgs synced at branch nixos-unstable, and cherry-pick this patch. Cache will be available as usual. Then, to update, rebase to upstream/unstable and push changes (to your fork) and stale patches will be automatically removed when not necessary. It is fairly simple.
