From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkd just stops managing my wlan0 after some generation changes
Date: Sat, 10 Jun 2023 00:42:50 +0000
Message-ID: <195777.c1585311959@nixpkgs.nixlore.dev>
In-Reply-To: <195777@nixpkgs.nixlore.dev>
References: <195777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195777#issuecomment-1585311959
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens Thanks. I'll try to drop in on that room next week sometime.

I was thinking that I could do it somehow with `services.systemd-udev-trigger.restartTriggers` but I can't get that to work, and in any case I'm not sure what to put in the list of triggers. It seems like the [documentation](https://search.nixos.org/options?channel=unstable&show=systemd.services.%3Cname%3E.restartTriggers) isn't entirely accurate and you can't put just anything in the list. The items get converted to a string and put into the unit's `X-Restart-Triggers` field, so it needs to be resolvable to a store path.
