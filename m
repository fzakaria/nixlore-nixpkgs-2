From: "TECHNOFAB11" <TECHNOFAB11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DRAFT: nixos/systemd-boot: add boot counting feature
Date: Wed, 23 Aug 2023 10:05:34 +0000
Message-ID: <250937.c1689673441@nixpkgs.nixlore.dev>
In-Reply-To: <250937@nixpkgs.nixlore.dev>
References: <250937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250937#issuecomment-1689673441
X-GitHub-Login: TECHNOFAB11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem is that all the entries get regenerated on rebuild, so every rebuild `tries` will be reset. Technically not a big issue as rebuilding only works if the system booted, but old bad boot entries will lose their bad "label". This will also mean that `tries` will always be the same for every entry, so boot counting cannot be enabled/disabled nicely just for specific entries/generations.

This approach feels a bit wrong.

Another possibility would be to use bootctl to reboot into the new generation as a one-off and if that fails it should automatically reboot back into the previous generation. Not as nice as boot counting though and especially not as universally usable (having to run commands vs. systemd just doing everything for us)
