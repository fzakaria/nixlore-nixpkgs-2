From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: deterministic .desktop file
Date: Thu, 11 Jun 2020 09:17:33 +0000
Message-ID: <89179.c642523491@nixpkgs.nixlore.dev>
In-Reply-To: <89179@nixpkgs.nixlore.dev>
References: <89179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89179#issuecomment-642523491
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only reason against closing, it's that I prefer to be more deterministic, instead of picking the first sway version in PATH

I guess this is a matter of definition. I'd e.g. still consider this perfectly deterministic. A reference without the absolute path is just more like a global and mutable variable in a programming language while a reference with an absolute path is of course immutable as the referenced content in the Nix store is immutable (and depending on what we'd like to achieve both behaviours can make sense).

> I don't know much about Sway but it seems to me that if a user chooses to set up Sway in Home Manager then they don't really want a `sway.desktop` but a `home-manager.desktop`.

HM can generate a `home-manager.desktop` file but unless you reference that from the NixOS configuration or patch display managers they won't find it.
