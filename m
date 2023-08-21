From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budgie.budgie-desktop: 10.7.2 -> 10.8
Date: Mon, 21 Aug 2023 02:09:39 +0000
Message-ID: <250428.c1685511510@nixpkgs.nixlore.dev>
In-Reply-To: <250428@nixpkgs.nixlore.dev>
References: <250428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250428#issuecomment-1685511510
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this is the best way to go about it.

Hmmm, if you are thinking of getting this done in a smaller diff, I can think of

1. [Pass `revert = true;` to `fetchpatch`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22revert+%3D+true%3B%22+language%3ANix&type=code).
2. Or, simply rebase the [`plugins.patch`](https://github.com/NixOS/nixpkgs/blob/3c2d8aa41761148b725eda137900e29822129a30/pkgs/desktops/budgie/budgie-desktop/plugins.patch),  [the commit](https://github.com/BuddiesOfBudgie/budgie-desktop/commit/f95a9c64b846c5a9d2aa1a28945fd3886e005507) actually sounds like a no-op for NixOS, since `Budgie.HAS_SECONDARY_PLUGIN_DIRS` likely won't be true.

@ofborg test budgie
