From: "AgathaSorceress" <AgathaSorceress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `element-desktop`: config.json is ignored
Date: Sun, 18 Jun 2023 10:03:41 +0000
Message-ID: <222924.c1596081322@nixpkgs.nixlore.dev>
In-Reply-To: <222924@nixpkgs.nixlore.dev>
References: <222924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222924#issuecomment-1596081322
X-GitHub-Login: AgathaSorceress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so after looking into it more, I think the `config.json` files are actually the same, it's just that it tends to look very different depending on if it's used for an element-web instance or for configuring element-desktop.
I couldn't find good docs for a lot of the config options, but there's also [this](https://github.com/vector-im/element-web/blob/develop/docs/theming.md) page. It seems that some time after I originally wrote my config (looks like March 2022) they renamed everything to use snake case instead of camel case.

Weirdly enough, the config with camel case options works with `element-desktop 1.11.31` on Arch, but the same config doesn't work with `element-desktop 1.11.31` using the nix package unless everything is renamed to use snake case.

I'm still not sure why this is the case, but I guess the solution is "make sure your `config.json` does not have camel case keys"
