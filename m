From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.05] sway: 1.6 -> 1.6.1, wlroots: 0.13.0 -> 0.14.0
Date: Thu, 08 Jul 2021 11:46:05 +0000
Message-ID: <128459.r701961704@nixpkgs.nixlore.dev>
In-Reply-To: <128459@nixpkgs.nixlore.dev>
References: <128459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128459#pullrequestreview-701961704
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR currently contains both `libdrm: 2.4.105 -> 2.4.106` and a commit which reverts that update so I'd say we should certainly drop both (even though it doesn't really change the end result).

And what's the current state on this?:
> Additionally I though we intended to backport the wlroots update as wlroots_0_14 (#128036 (comment)) or are you against that idea?

Currently this PR doesn't use that approach. If we don't want to use that approach it might make sense to drop wlroots 0.13 entirely like on `nixos-unstable`: https://github.com/NixOS/nixpkgs/issues/118838

Anyway, I'm fine with both approaches so this is mainly a question because no explicit decision was made so far (apart from the diff).

> Edit: before anybody considers a merge here, an ACK from @primeos should be awaited :)

I'll give this an ACK then (despite requesting changes here) in case anyone wants to merge it ;) I haven't done any testing and don't use NixOS 21.05 but the idea and diff LGTM (although certainly not risk free, there are a few changes that could be considered "breaking" but hopefully it won't affect any actual setups in a meaningful way). Other than the two libdrm commits this should already be ok.
