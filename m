From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 06 Mar 2021 19:29:38 +0000
Message-ID: <102547.c792034923@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-792034923
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In #114482 how do I set `pulse.min.req = 32/48000` in `pipewire.config.pipewire-pulse`? If I set the value as a string, it is written with quotes in `/etc/pipewire/pipewire-pulse.conf` and PW doesn't pick that up.

That is currently not possible since nix fails to parse `32/48000` as a number and decides it's a string instead. It would be so nice if pipewire could just use fully conformant JSON as its config but for now it seems we just gotta pile hacks upon hacks to make config generation somehow work. Ironically there have been quite a few upstream commits recently about allowing writing various config entries in quotes. Guess this one just wasn't part of the list.
