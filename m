From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/steam: Add fonts to /usr/share/fonts in the FHS
Date: Sat, 15 Oct 2022 21:14:09 +0000
Message-ID: <195521.c1279833449@nixpkgs.nixlore.dev>
In-Reply-To: <195521@nixpkgs.nixlore.dev>
References: <195521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195521#issuecomment-1279833449
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best option here would be to not rely on `config.fonts.fonts`, as it is dependent on each system, rather than a reproducible list of fonts. Instead, we should set up a `/usr/share/fonts` inside of `fhsenv.nix` which contains only the one or two specific fonts that the game itself requires, including a comment of `# Game Name` why it was added.
