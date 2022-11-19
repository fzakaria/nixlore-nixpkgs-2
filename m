From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Sat, 19 Nov 2022 14:37:05 +0000
Message-ID: <201734.c1320898840@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#issuecomment-1320898840
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...]
> i guess i should convert
> 
> https://github.com/NixOS/nixpkgs/blob/3c5cc34fac30437567fb71882c19112fbde27bee/pkgs/development/interpreters/python/python-packages-base.nix#L17-L29
> 
> to overrideAttrs and passthru?

That should help.

I tried collapsing the whole python packaging function into an overlay once, but that didn't work out because it would change the interface just enough to be incompatible, because some name collisions happened. I don't think we have to be that ambitious, so I'm only telling this to make sure you don't go down that path. The goal should be to replace `//` on the package attributes. The code you linked seems to be about derivation arguments though? Not sure.
