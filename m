From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 24 Apr 2021 14:53:49 +0000
Message-ID: <102547.c826104694@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-826104694
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically everything that I have written down in the OP are things that I've come across multiple times by now and should probably be part of the wiki page. Mentioning the fact that arrays are replaced, not merged in Nix is pretty important since it can have unintended consequences when people copy & paste snippets from the wiki without being completely aware of what they are doing.

Bluetooth support is currently one of the big selling points of pipewire so everything related to setting that up would be good to have down in the documentation. (i.e. the mSBC setup for slightly better sound quality in calls) Maybe also some explanation of profile switching (A2DP vs HSP/HFP) with pavucontrol or some other tool.

And the Pro Audio profile for multichannel interfaces + null sinks for customizing, even if one isn't quite doing audio production work would be good too (for example the Komplete Audio 6 confuses pulse applications to no end so this is a relatively elegant workaround).

One thing that's soon obsolete from the OP is the script that uses `jack_connect` to connect the null sinks to the actual audio interfaces: pipewire 0.3.26 adds a `pw-link` utility which seems to do the same but without pulling in JACK packages: https://gitlab.freedesktop.org/pipewire/pipewire/-/wikis/Migrate-JACK#jack_connect-jack_disconnect so if you add that part, please do it with pw-link instead of jack_connect. I'll update the script in the OP as soon as the nixos package updates to 0.3.26

The manually-run script isn't exactly the most elegant solution but I guess it could be set up to run automatically when the DE starts (I haven't bothered figuring out how yet). Eventually I hope to get wireplumber packaged, which AFAIK should allow for automatically connecting nodes via lua scripts.
