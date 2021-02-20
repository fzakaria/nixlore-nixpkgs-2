From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Sat, 20 Feb 2021 00:30:14 +0000
Message-ID: <113716.c782477917@nixpkgs.nixlore.dev>
In-Reply-To: <113716@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#issuecomment-782477917
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this should be solved at wpa_gui side not at wpa_supplicant side

The thing is, both `wpa_cli` and `wpa_gui` send a `SAVE_CONFIG` to `wpa_supplicant` with a payload, so the actual logic regarding how changes are persisted is implement in `wpa_supplicant`. Or am I misunderstanding the approach you're thinking of? :) 

> It is against declarative nature of the service if config is read from an external file

Yes. OTOH I think that a boundary of declarativity is reached: while I like to configure frequently used networks declaratively, I don't want to rebuild my system for let's say a hotel wifi.

Would you prefer a solution where this behavior is opt-in?

> It may crash if the external file is incorrectly formatted et

That's a valid concern!

Please note that I don't expect this to be merged kinda soon. This was mostly intended as an "experiment" for now. Before this hits upstream master, a few more people should review this (especially the C patch). To give this some kind of basic test coverage, I'll use this on my laptop for now to see if I encounter any issues.
