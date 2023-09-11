From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/kernel: include nvme kmod by default
Date: Mon, 11 Sep 2023 05:08:48 +0000
Message-ID: <254412.r1619131450@nixpkgs.nixlore.dev>
In-Reply-To: <254412@nixpkgs.nixlore.dev>
References: <254412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254412#pullrequestreview-1619131450
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

That's the same change as I had to do when moving my SATA based setup to an NVME based setup.

Something more of an observation on the side: the comment above in this file indicates that everyone would be generating config based on the nixos installer. However, when upgrading systems (and I think we can expect more SAS/SATA -> nvme moves in the future) with existing configs this can easily create unintuitive breakage. It took me an hour to figure out what was wrong on my system because systemd just ends up in a bad place and doesn't even give you an emergency shell easily. I've also talked to others at Nixcon that experiened the same upgrade issue.

Reviewed-by: ctheune <ctheune@users.noreply.github.com>
