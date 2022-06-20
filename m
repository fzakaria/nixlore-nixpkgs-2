From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate modules docs to markdown
Date: Mon, 20 Jun 2022 17:15:20 +0000
Message-ID: <175586.c1160682402@nixpkgs.nixlore.dev>
In-Reply-To: <175586@nixpkgs.nixlore.dev>
References: <175586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175586#issuecomment-1160682402
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Home Manager doesn't have to use `mdDoc` until they've updated their tooling, or they could make an instantaneous switch if they like. They control both their modules and their tooling, so I don't see a problem here.

I think this situation is not optimal: since Home Manager inherits e.g. `lib.literalMD` from nixpkgs it should probably also inherit the associated logic. I feel like there's no good reason to have more than one way to render option documentation. But indeed this is tangential to this issue.

> Flakes are experimental anyway, so I don't think this is a blocker?

The confusingly-named `flake-info` tool also indexes nixpkgs options and packages, BUT I just remembered that since https://github.com/NixOS/nixos-search/pull/460 we use `options.json` directly, and the MarkDown translation here happens before `options.json`, so we should be fine.
