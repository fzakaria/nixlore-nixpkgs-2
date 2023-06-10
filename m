From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkd just stops managing my wlan0 after some generation changes
Date: Sat, 10 Jun 2023 00:17:49 +0000
Message-ID: <195777.c1585301536@nixpkgs.nixlore.dev>
In-Reply-To: <195777@nixpkgs.nixlore.dev>
References: <195777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195777#issuecomment-1585301536
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@neilmayhew I guess you could indeed workaround this by adding that command as a activationScript. (which runs when the generation is activated, so presumably should work sequence-wise)

But I suspect there's some other broken assumption, or missing condition for triggering a restart, or something unique about NixOS that somehow requires udev to reload for networkctl to pick up interfaces correctly.

I think this should be brought to the systemd Matrix room for a consult. We have some NixOS folks that seem to know a *lot* about systemd and how it's used in NixOS.

Unfortunately, this isn't something I can push on right now, but I do have devices that are wifi only, so I'm anxious for a workaround/solution.
