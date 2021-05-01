From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: change systemd network target
Date: Sat, 01 May 2021 19:15:47 +0000
Message-ID: <120309.c830680825@nixpkgs.nixlore.dev>
In-Reply-To: <120309@nixpkgs.nixlore.dev>
References: <120309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120309#issuecomment-830680825
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my raspberry pi 4 the difference between `network.target` and `network-online.target` equates to 52 seconds, even if the DHCP lease is configured 7 seconds after `network.target`. With the value that home-assistant puts on having things local I'm strongly against defaulting to `After=network-online.target`.

Personally, I think this is what overwrites are for. Maybe add yours and your use case to the wiki?
Either way your automation should be able to gracefully act around network outages, wherever and whenever they might occur.

> Adding the target manually is an option and also what I'm doing right now, but it is rather hacky to NixOS standards

I disagree, this is pretty common when your setup becomes opinionated.

> So, may I suggest adding an option to wait for network-online instead of network?

Not really a fan, given that is so easy to override.
