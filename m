From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi: revert closing firewall port by default
Date: Mon, 12 Dec 2022 13:03:00 +0000
Message-ID: <205399.c1346455717@nixpkgs.nixlore.dev>
In-Reply-To: <205399@nixpkgs.nixlore.dev>
References: <205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205399#issuecomment-1346455717
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some interesting points so far. At this point my biggest concern with proceeding to merge this would be the inevitable slippery slope we would see afterwards, as in someone saying "In my opinion a web server is useless without having a hole in the firewall!". Two reasonable courses of action that I would propose from here are:

1. Continue with `openFirewall` defaulting to `false` and add an entry to `warnings` in the `avahi` module if the firewall is enabled but the `openFirewall` option has not been set to true.
2. Draft up an RFC for an official written policy on firewall behavior in NixOS so we can avoid the slippery slope mentioned above.

Are either of those solutions acceptable to anyone/everyone?
