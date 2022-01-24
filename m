From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 24 Jan 2022 18:20:54 +0000
Message-ID: <102547.c1020403469@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1020403469
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The capture.props thing is a thing in pipewire proper, no session managers involved. In fact, the git version of pipewire can be used without a session manager now (for very simple setups).

Yeah, it connects to the "first" device that has a port with a name matching the audio position, or the matching port of the target node if one was defined and it exists, quite reasonable IMHO, just not documented as aggressively as it probably should.

I run filter-chain as a separate service since that's how the example config documents it. It would probably work in the main pipewire config too, but I have been too lazy to change it and it provides an extra bit of isolation so filter-chain crashing won't take down the whole audio server. Not that that has been a problem after I got the config to work in the first place.


Echo/noise cancelling should definitely be the default for communication apps, but for other stuff it's not as obviously wanted.
