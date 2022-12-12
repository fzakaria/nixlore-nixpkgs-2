From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi: revert closing firewall port by default
Date: Mon, 12 Dec 2022 14:07:35 +0000
Message-ID: <205399.c1346571004@nixpkgs.nixlore.dev>
In-Reply-To: <205399@nixpkgs.nixlore.dev>
References: <205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205399#issuecomment-1346571004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Continue with `openFirewall` defaulting to `false` and add an entry to `warnings` in the `avahi` module if the firewall is enabled but the `openFirewall` option has not been set to true.

When a webserver port is closed you at least get an error message that you could not connect to it and it is pretty obvious that the firewall is closed. Also that is the default for a long time and not a recent breaking change.

> Draft up an RFC for an official written policy on firewall behavior in NixOS so we can avoid the slippery slope mentioned above.

Feel free to do that *afterwards* but I will not be leading this. 

---


Can we get his merged rather sooner than later and do all the discussion afterwards? I do not wish to explain this to 25+ people the next weeks why they cannot stream audio anymore and why reverting such a breaking change took multiple weeks.
This was only changed a couple of days ago and reverting parts of it shouldn't be such a big task especially when the breakage is rather sneaky and hard to debug.
When such changes land on staging-next and they create more fallout then expected then they are also often reverted.
