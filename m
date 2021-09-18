From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra's webkit-gtk is a cache-miss for anyone with nixpkgs.config.pulseaudio enabled...
Date: Sat, 18 Sep 2021 00:33:16 +0000
Message-ID: <138332.c922146936@nixpkgs.nixlore.dev>
In-Reply-To: <138332@nixpkgs.nixlore.dev>
References: <138332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138332#issuecomment-922146936
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is the first time I'm noticing this, I'm making assuming that every other dependency of the browsers I've ever used *must* have been built with `pulseSupport = config.pulseaudio or (something that evals to true)`. Otherwise I would've been experiencing rebuilds for a long time.

Thus, I think we should change `libopenmpt` to act similarly so that Hydra is building more in line with other pkgs in nixpkgs that seem to err on the side of supporting pulseaudio (when targetting linux).
