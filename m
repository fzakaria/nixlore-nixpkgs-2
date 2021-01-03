From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: fix hardware acceleration
Date: Sun, 03 Jan 2021 14:17:50 +0000
Message-ID: <108224.c753624270@nixpkgs.nixlore.dev>
In-Reply-To: <108224@nixpkgs.nixlore.dev>
References: <108224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108224#issuecomment-753624270
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an RFC that specifies which behavior maintainers should adopt when making a systemd service? (diverging from upstream, security considerations, NixOS-specific adjustments, ...)

With the way NixOS is structured I think it will be difficult to find consensus on that :smile:

My opinion is that `systemd` hardening **upstream** is the most ideal route, so we should put our effort into upstream PRs to make these changes. I concede that there are many projects with zero interest in `systemd`... so it is a balancing act of when to give up on upstream accepting changes and doing it ourselves in NixOS.

I've [recently](https://github.com/NixOS/nixpkgs/pull/100892) [become](https://github.com/NixOS/nixpkgs/pull/100063) a [fan](https://github.com/NixOS/nixpkgs/pull/100060) of the `systemd.packages` option in NixOS, which is a great choice when upstream is receptive.

Are you interested in creating a PR upstream to add your changes, then seeing if we can get the upstream unit to work on NixOS? Even if it doesn't work out it will still be a set of upstream eyes reviewing and commenting on your changes.

@GrahamcOfBorg test jellyfin
