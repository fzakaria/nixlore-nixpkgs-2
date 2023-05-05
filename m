From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: fix util-linux dependencies in install script
Date: Fri, 05 May 2023 15:11:42 +0000
Message-ID: <227696.c1536405991@nixpkgs.nixlore.dev>
In-Reply-To: <227696@nixpkgs.nixlore.dev>
References: <227696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227696#issuecomment-1536405991
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this has to use a "minimal" util-linux ideally to avoid exploding the "already big" closure size of nixos-install. You can have it by overriding util-linux to disable support for everything except if you can make a case for why we would need something.

I don't understand this.  Surely the thing to optimise for is the overall size of the installer image, which already comes with a util-linux installation.  In which case, the way to get the smallest size would be to reuse whatever util-linux is already present, rather than adding another variant, which will increase size since now we have to include two copies of util-linux?
