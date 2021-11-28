From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: add wrapGAppsHook fixing open/save GUI
Date: Sun, 28 Nov 2021 09:45:36 +0000
Message-ID: <147592.c981054565@nixpkgs.nixlore.dev>
In-Reply-To: <147592@nixpkgs.nixlore.dev>
References: <147592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147592#issuecomment-981054565
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I can't reproduce it, given @jtojnar's explanation and the error you get @ckiee, I'd say it's reasonable to merge.
>
> @ckiee would you mind checking whether it's also an issue on 21.11? If that's the case, we should also backport.

I made this PR on top of a 1-month old nixpkgs on a system running the same revision + a few private patches so there's definitely room for things that could cause that.

- Rev `f3e7e37dfb30f3380832c653867368180deaae93` (before this merge on master) uses QT style file dialog.
- `nixos-21.05` (`6c0c30146347188ce908838fd2b50c1b7db47c0c`) uses QT style file dialog.
- Rev `759bd01aea19b1e0bd9a2d847c2637e16469fc04` (what I pin nixpkgs to, about a month ago on master) crashes.

It seems something else already fixed this but a typo while using magit prevented me from noticing. (I intended to base this branch off of master, not my private branch)
