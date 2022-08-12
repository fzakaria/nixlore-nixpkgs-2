From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: unify initrd fstab generation logic with system fstab
Date: Fri, 12 Aug 2022 13:31:43 +0000
Message-ID: <186163.c1213113316@nixpkgs.nixlore.dev>
In-Reply-To: <186163@nixpkgs.nixlore.dev>
References: <186163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186163#issuecomment-1213113316
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we can copy the complete implementation over from
> 
> https://github.com/NixOS/nixpkgs/blob/6b13dd0e9e7e0097bf796394386f0e88c33b172e/nixos/modules/tasks/filesystems.nix#L280
> 
> and fix this once and for all.

I actually wonder if they could just share an implementation rather than copying it. They couldn't just share the same value though because the initrd fstab only should have filesystems marked needed for boot (i.e. definitions where `utils.fsNeededForBoot` gives `true`), so it'll probably require more work to do that

I'll look into it briefly a bit later, but if I have to touch more stuff than I am comfortable with to do that, I'll just copy an abridged version of the implementation instead and update this PR (abridged since some stuff like swap handling or dump/pass numbers is unnecessary in initrd fstab)
