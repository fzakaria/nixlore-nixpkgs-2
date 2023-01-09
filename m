From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/steam: Add fonts to /usr/share/fonts in the FHS
Date: Mon, 09 Jan 2023 00:36:28 +0000
Message-ID: <195521.r1239861286@nixpkgs.nixlore.dev>
In-Reply-To: <195521@nixpkgs.nixlore.dev>
References: <195521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195521#pullrequestreview-1239861286
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi again! I see we are still using `config.fonts.fonts` for the PR, but that is problematic as its based off your nixos configuration and will not build in a pure context.

This is since `config.fonts.fonts` is only set if you build it together with a NixOS configuration whose enabled `config.fonts.enableDefaultFonts`, `config.services.xserver.enable`, or set up by yourself.[^1]

If there is a font missing, for example if liberation fonts were required for a game, adding `pkgs.liberation_ttf` into the packages could work. It would require testing and naming the game which that fixes. I am unsure if adding fonts into the fhs is best practice, but it is better than relying on `config.fonts.fonts`.

Also reading online about this issue, it may be an issue with some Unity games relying on non-free Microsoft fonts only?[^2] If so, installing `corefonts` through wine or winetricks could be the fix for these specific games. Again, testing which fonts a game needs, then naming the game that needed them is of much help with how we can go forwards with this PR.

[^1]: https://github.com/NixOS/nixpkgs/blob/2e751c0772b9d48ff6923569adfa661b030ab6a2/nixos/modules/config/fonts/fonts.nix#L76-L79
[^2]: https://www.reddit.com/r/wine_gaming/comments/tlp3st/issue_with_unity_games/
