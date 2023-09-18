From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Mon, 18 Sep 2023 18:54:49 +0000
Message-ID: <253876.c1724196170@nixpkgs.nixlore.dev>
In-Reply-To: <253876@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1724196170
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we not dissolve into drama for this please lol

This phrasing and then linking this into a Matrix channel is questionable at least.

> Considering that @delroth never committed to said module, that was presumably not the issue there.

I disagree with the metric: taking care of sudo means that you'd also need to touch the module _if_ necessary. Perhaps this wasn't the case in the time @delroth did that. However if that becomes necessary now, it's also necessary to check that sudo-rs is still fine.

I'm sure it wasn't meant that way by you, but especially the `Nobody is asking you to maintain sudo-rs?` seems pretty dismissive.

> The current situation is that there is no documented maintainer for the sudo module (as opposed to the drv you maintain)

Yeah, but the `meta.maintainers` is not really enforced on NixOS modules. RIght now maintaining a package implies in most of hte cases that said person also looks after the NixOS module.

I still think it'd be preferable to create a `security.sudo-rs` (or whatever namespace) which does all the `sudo-rs` specific stuff. As soon as it's an actual drop-in replacement, we can still merge the two together.
